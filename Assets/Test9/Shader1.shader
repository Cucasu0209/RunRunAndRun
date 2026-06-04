Shader "TrungShader/Shader1"
{
    Properties
    {
        _ColorA ("ColorA", Color) = (0,1,0,1)
        _ColorB ("ColorB", Color) = (0,0,1,1)
        _ColorStart ("Color Start", Range(0,1)) = 0
        _ColorEnd ("Color End", Range(0,1)) = 1
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            #include "UnityCG.cginc"

            float4 _ColorA;
            float4 _ColorB;
            float _ColorStart;
            float _ColorEnd;

            struct MeshData
            {
                float4 vertex : POSITION;
                float3 normals : NORMAL;
                float4 tangent : TANGENT;
                //float4 color: COLOR
                float2 uv0 : TEXCOORD0;
                //float2 uv1 : TEXCOORD1;
            };

            struct Interpolator
            {
                float4 vertex : SV_POSITION;
                float3 normal : TEXCOORD0;
                float2 uv : TEXCOORD1;
            };

            float InverseLerp(float a, float b, float v)
            {
                return (v-a)/(b-a);
            }


            Interpolator vert (MeshData v)
            {
                Interpolator o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.normal = mul((float3x3)unity_ObjectToWorld, v.normals);
                o.uv = v.uv0;
                return o;
            }

            float4 frag (Interpolator i) : SV_Target
            {
                float2 t = floor(i.uv * 5)/5;
                return float4(t,0,0);

                //float4 t =  saturate  (InverseLerp(_ColorStart, _ColorEnd, i.uv.x));
                //float4 outColor = lerp(_ColorA, _ColorB, t);
                //return outColor;
            }
            ENDCG
        }
    }
}
