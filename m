Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977078;
	b=Oxt35LX/6ZqSYL1uqi25yfsRvfmMl9W4Z4lID3lJ7pqckiwRVJz/UyMd4fqKx0uksZpE
	 +yd0gD3cZInqZQedc4RjstqcAtD/BezQPTZmhMw5rSo87V6XpAYxyo2Bip/TnqjoP77lY
	 DH27Fhfd2sBhaPA5wupNeyLBEfaSHl++fdMRsM9N5ML18zOoITJncfctmLds8/UqWGYd4
	 nXKAaIi73z9oza9zJPd1M17qC+n4uF5pAJ5yqROKfv2kVMoZyjGQzcqNNaey+BkSMejhI
	 PUU/a7pguz3VeJQxksZLjYIeftUVmkT28nTo5tfkbicf95S/nNvqaXessitf303RBZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=;
	b=AXupeFk+CYyxVa6Zi5h2sjRf6atQdWC2vMpUGTIm+MVPKYWHKg/XbUFXNfLPIQkK/W45
	 /CBd+bl0zQ2MOUYat4qA/KdzQpvNWdXPU3oWW2HBcjqodjpeeh2gHWUD5G+WunrUJag35
	 cEiltJ0mkH38tnSMjjaX4r1G0jvjhef0GY0sFIIEds4Czx4RxTN6ig8CVpoiJnKgwUuEG
	 2pV8h4uQp/2gwuRCFi2qnKbFa5WWRB1ewDah3at63AC1NizKJTKFj2FH40VoO3RKrWJMO
	 WgEyxEUWX544w3Aos6ME02lKUHlxeiGlW2ZnbgZfut8w4bxWYyF+Nij41MtgF+/jAnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PteR0dMh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bILSYGMs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800B4606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800B4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PteR0dMh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bILSYGMs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JKMT3924095
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=; b=PteR0dMh2Or3QoKk
	qG3sXefk08uBCVuOeTGj2gX2TpiPSvC/TzUpc4d0UYxyCC2mpAT03RTgH3SYMcMs
	HANyUrqraAxBii7NmblvAw+sJCrMn/Bsxhzz1bkMoKNKz0Zy5QTSSmO2G7S7as0k
	GYSX3f2SiyErTFPs8uT17ioO+NnDGVkOEmUkicive6IRC1dIALDQf7uz904WH+Vb
	jFVTO5wAgbmbJo66rDh0YCu7M7GZ3laHgO4owUJymsEpLN4YWgMe3mL9bdNkgfbS
	aB6jisdNOyAYQOBZlmSoP3vg5CliZL0Gs4jV3gef1jTG2jtSy/YqD8eqqt2wmt7G
	Ng+0Kg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90dmr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:17:56 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1426146b3a.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977075; x=1797581875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=;
        b=bILSYGMse+dDQjoJOfzG6OQMwZsel0Oo1F7b1XNznuGAb2BKN1cbXz07iH+/XhFsPO
         0dqaqWL1fdWRz0vWJj7Ywr3Ct8OQ0hahbuehstNNgs/G0TYm1I1pFLnl6sL6mgoRsmMc
         dqMCppAN4LuSKhSWaLJ1qasTEPItA0FUIYAhYLCZTSD5QRO1A3VIxUOhFPkKGqMiFOK4
         Y+ZBEUvIIcVfmcCaA1hZcarEfpn/M8y5DPk2Xk+gR887K5f+Ame6u1bP1jC7xCdrUqKI
         bmreP8NsplWVUSQEHUr/YXGnhEE4Hc+O/L4+9Uw9n7OgAbVJSDHDOy8lf5vaSLdEXCp/
         vAsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977075; x=1797581875;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=;
        b=XTEpVAEXxeKlpdE2zLENscAkBqUNVd8SpHSL+SNdRDyRVBteaAJOSZz/mRG8YKa1DR
         QR/2sOqGWB8jTZzGEnfSk32bDo1/dW8C1FruNezrcAXoNiT/xOZasQsE5kjYibXFt+r5
         3qkNl9Jc7VJSwV1BUZu2/1KzZ4ghsyQ5mPTYfU5Yu1ikl62+Uzb6dNRp/GVhbMDT8IcG
         L0W81P2weuMOI16WC1eYS2V1Vx88zom9qhHaKmg9EY1bgYPfr6tdHaZX83AN+CIoMnjF
         ijVsHsTlgdV3dFDNq02/HtAjqioZHGebR5G6bEhFEQvHTCKPx7xMZbxho1oSQP5OCl25
         osGQ==
X-Forwarded-Encrypted: i=1; AL+hErF8e4YAQIkAWPAtNxBePuXsUBdTXBXlJUpg9sq8IJwyPqjFAkbqLBo48SL6rjjd7+fbI2qBA4EcSUxB@vger.kernel.org
X-Gm-Message-State: AB4q+uHcykUdoukC/lOnOuze2wIEUaxyaUY+l1mm21CiFEA5YfnyzIcl
	adUE8JnC5wu50ESOZ43nxs+sx/LJfAuNl1mlWUmKvkyrif4LBv/LtP+A3fzNeleELRsz77aQS69
	eRhD3gyoZqMF6ZhlNNGYjEtEKcCQbbysWbBLJdqU3oitsN9ogFrmm/O8yukLD0v9V
X-Gm-Gg: AZFdTZfwUwxuICBrYK2C/u+Yy1i2WuOPF0AOVHZGEevC2qqrsgbVWbvUvdoVI4MaOrl
	wC5wiC3a569wocR1ummPM2COPnf/tTtIH+8SAj8s3QR8gTOzy318Qk/b91QvBx8+RHUkFfutyCM
	n9p3E7r/bdW2Uat4WFpNMmsyNddoak8DmvXJ/TbWIyuMCQdks5N+Qv+lXO6BRD1wrHABQjWpl4W
	dsCVlm5JbmTpr40fpubK19yqoLPLyGd3aUu1Fnwk5Qotjrbfy8yTKi+mU7Zd+BzYGV+8oYpXG13
	8XfRjgSi1fcmlBmqNA2v1HvdeSqOl+6zi69arnl0VqnYIBEwj86jDgqaX5xPsiX0rciA9MXkTcO
	sVJ2AkAMCMhGzJaoyPWZ15RrkwdSlsHYlTn9Nx6+fBeX+SUTQzwO1SmZp+MpV9dgBcUtJJLG6aW
	TbcVrY0SEKMHi6GqqpM3rT6B5ep8F67RVVRFBvtEWtytkfnVSbtli5WNHWv6NGU4aLfA==
X-Received: by 2002:a05:6a00:1daa:b0:8e2:5976:3e47 with SMTP id d2e1a72fcca58-8e7c78c7daamr1933757b3a.11.1796977075455;
        Fri, 11 Dec 2026 00:17:55 -0800 (PST)
X-Received: by 2002:a05:6a00:1daa:b0:8e2:5976:3e47 with SMTP id d2e1a72fcca58-8e7c78c7daamr1933734b3a.11.1796977074978;
        Fri, 11 Dec 2026 00:17:54 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e87b551becsm556339b3a.48.2026.12.11.00.17.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:17:54 -0800 (PST)
Message-ID: <0daae75a-d662-4d9d-8c04-9e16044b859c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:47:49 +0530
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: crypto: qcom-qce: document the Seca crypto
 engine
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261209-seca-qce-v1-1-54d51b39df7c@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261209-seca-qce-v1-1-54d51b39df7c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX4Czrm0CN/YN0
 2MIldmr95yUBFZ5PgWM8v332XseOgTDtaAL4XkEJYlO8amdhNHKGceLNsiBDEWn3Vqc12ZQIgeG
 OuRG0m1vrZqURAUPbuWu2K/nVNVsFH4=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bb1b4 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=YieGK-6WMtHxuM8UpQkA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: -CJLCKhET7TqDkJ3IFuOjAkBiTuEYc3C
X-Proofpoint-ORIG-GUID: -CJLCKhET7TqDkJ3IFuOjAkBiTuEYc3C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX0sQsBMWghPvj
 Zx35NBX65YS3PiKTEPPQlXN7ZN3l3YTAk6i4Xw8EJwPooXOIzH8nJ8NPGDZa+NzXftw4R1ebLPy
 UoJCqR21p+e1er5D3H2QGgXlM4/LEwZ1WQoH6cVk3W5qw3Yi8WN2Ax+aMoUG6rG4eG3EbQaKuZs
 SFQfXD8WN2uDUZkyEpVvpvrZ2GgRDDosdhpMAFTwBqeIniXun/7kcqIMZN2uKRI60b4zJGZwQ7/
 40YfPnBzCkA6CE4e8xJA274IgrtoAp3OftWFa311bUlvJZTAboy1SB0ZajaHAvLadTB4tdlU+sh
 NvbBLwcFbRggBGa6tXF8dBF46/mKjhqqkxpenhSlau551IFEaeXrX12Va9IKhT6Py2lmDefrvdH
 09gLcjisZE3jX1KYZ/AbLBNsNWmJwQH1rYOpzEePm7EbrcgjfbUxItYqngfQ0g1ktj5IVEpCP+8
 uY+wVbErcNq1Bc/6hOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032

On 12/9/2026 10:15 PM, Bartosz Golaszewski wrote:
> Document the crypto engine on the Qualcomm Seca platform.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/crypto/qcom-qce.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
> index 5a653757ee752b004d1c9778e512b74ece469f36..f0aa9612895a02c98da5bcac1faa97ca5aa389e7 100644
> --- a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
> +++ b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
> @@ -54,6 +54,7 @@ properties:
>                - qcom,qcs8300-qce
>                - qcom,sa8775p-qce
>                - qcom,sc7280-qce
> +              - qcom,seca-qce
>                - qcom,shikra-qce
>                - qcom,sm6350-qce
>                - qcom,sm8250-qce
> 
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261209-seca-qce-40fa9a482078
> 
> Best regards,

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
