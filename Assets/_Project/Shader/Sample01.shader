Shader "Tues45/Sample01"
{
    Properties
    {
        _MainTex ("MainTex", 2D) = "white" {}
        _Color ("Color", Color) = (1,1,1,1)
    }

    SubShader
    {
        Tags 
        { 
            "RenderType"="Opaque"
        }
        Pass
        {
            Name "Sample01"

            HLSLPROGRAM
            // vertex関数と fragment関数を指定する
            #pragma vertex vert
            #pragma fragment frag
            // Core.hlslをインクルードする
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"


            TEXTURE2D     (_MainTex);
            SAMPLER(sampler_MainTex);

            CBUFFER_START(UnityPerMaterial)
            float4 _Color;
            float4 _MainTex_ST;
            CBUFFER_END

            // 頂点シェーダーに渡す構造体
            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS   : NORMAL;
                float2 uv         : TEXCOORD0;
            };
            // 頂点シェーダからフラグメントシェーダーに渡す構造体
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv         : TEXCOORD0;
                float3 positionWS : TEXCOORD1;
                float3 normalWS   : TEXCOORD2;
            };

            Varyings vert(Attributes input)
            {
                Varyings output;
                // 位置をクリップ座標系に変換する
                output.positionCS = TransformWorldToHClip(input.positionOS.xyz);
                // 位置をワールド座標系に変換する
                output.positionWS = TransformObjectToWorld(input.positionOS.xyz);
                // ワールド座標系の法線を渡す
                output.normalWS = TransformObjectToWorldNormal(input.normalOS);
                // uv座標をそのまま渡す
                output.uv = TRANSFORM_TEX(input.uv, _MainTex);
                return output;
            }

            half4 frag(Varyings input) : sv_Target
            {
                return half4(_Color.rgb, 1.0);
            }

            ENDHLSL
        }
    }
}
