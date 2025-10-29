package com.example.untitled3

import android.R
import android.hardware.camera2.CameraManager
import android.location.LocationManager
import android.os.BatteryManager
import android.util.Log
import android.widget.Toast
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity(){
    private val CHANNEL = "battery_percentage_channel"
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger,CHANNEL)
            .setMethodCallHandler { call,result->
                if(call.method=="getBatteryLevel"){

                    val batteryLevel = getBatterrLevel()
                    Toast.makeText(context,"Battery Level: $batteryLevel%",Toast.LENGTH_SHORT).show();
                    result.success(batteryLevel)
                }
                else if(call.method=="enableOrDisableLight"){
                    val enable=call.argument<Boolean>("enable")?:false;
                    val succes=toggleFlashlight(enable)
                    if(succes){
                        result.success(true)
                    }
                    else{
                        result.error("UNAVAILABLE","Flashlight not available",null)
                    }
                }
                else{
                    result.notImplemented()
                }
            }
    }
    private  fun getBatterrLevel():Int {
        val batteryManager=getSystemService(BATTERY_SERVICE) as BatteryManager
        return  batteryManager.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)
    }
    private  fun toggleFlashlight(enable:Boolean):Boolean{
        try {
            val cameraManager=getSystemService(CAMERA_SERVICE) as CameraManager
            Log.d("MyPlugin", cameraManager.cameraIdList.toString())
            val cameraId=cameraManager.cameraIdList[0];
            cameraManager.setTorchMode(cameraId, enable)
           // val locationManger=getSystemService(LOCATION_SERVICE) as LocationManager
            return  true;
        }
        catch (e:Exception){
            print(e.toString());
            return false
        }

    }
}
