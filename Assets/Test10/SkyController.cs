using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class SkyController : MonoBehaviour
{
    public Material SkyMat;
    public float RotateScale = 10;
    float exporure = 0;
    float dir = 1;
    private void Update()
    {
        SkyMat.SetFloat("_Rotation", (Time.time * RotateScale) % 360);
        exporure += dir * Time.deltaTime ;
        if (exporure < 0) dir = 1;
        if (exporure > 5) dir = -1;
        SkyMat.SetFloat("_Exposure", exporure + 0.7f);
    }
}
