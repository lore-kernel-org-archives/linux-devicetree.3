Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097551;
	b=JpCi2SexP1P4T90LWDPJQDCPFvMdfwieHeWRG5Z3RosMVPvW9Y4r/LrOrUU7yMcL+rMm
	 jTmNIVfi2Qfxr6cV5bMLo9Y39urBMsov474r9qM0MZ7ptSk1cz7eOuWOlycqoASPm3ujM
	 r19wZ+ugYVY2nhobAPl76YBRsYGzFnl1oUFucuIpd8+lMv5yn38LxhqILZFu+sYwo7Bb8
	 xQFOY8CMtimc9Sd8TeuBrw4i4GgS5opVy2c/hjOu1K9ccxAWLmpQ13hNWruVbRkFOyYEo
	 EhEuVRYpdFb3ki1EPQsArFux0ee40TpoVghe2gZPSb3gVq0bIp/VLoqqtKMuEt3VeQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
	b=HTOA7x1bBUx7XCg0iyhU6q+Fj9Jji0Lp2+qgkNOeBWdyD33CQHCsh7O+RAw35WJQd5Ak
	 3VmE4amPAUUsTNoDUxEs5ZUb7RO3qa0RV9HVTWIXLuUsUdYWw1SzUzGv3VCc+fy2fF08e
	 5wX3gmTQgDruCFDzSI+kTR4etFMxuDKCwbdCTCq801LlW10VCM93ElmU/mtsUz67ZDttf
	 PXaHaigZItDxcVTWZLb/3I6q81EhsJ/uZhF8GSQYzO2vlHezhxlfYnpniJTO3eCmeUgbZ
	 80/b9Nfg9a7SszZoO5YvMrYhqetaDxK4l+QzagEpiHsoetCEK3uITwekpiIpJZbXfig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G98nrt4V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2WCtjvj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3263606A336
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 17:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3263606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G98nrt4V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2WCtjvj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58WJB1069449
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 17:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:references
	:subject:to; s=qcppdkim1; bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH
	9UUH9+CU=; b=G98nrt4VAsNXUmHjp7cx5WZh5cK2lGMHNXwJUo7O2XfCr9ww+wH
	98ZyNarvj5IY+rklbKiYPdOO0vb8uwJIf9ZWfKsnho6NJWEWmOfyZJ5kiWxHpeuk
	B/V2ddbV4KIi25m4xH5R0dD1fbg1qH4YAwMEuH+p5wo1z8omcOHxGOpCrbXY8Shp
	HQFG/z6SIow205W4ATEaHD74aKDmMY19m2uPRGBP/0gwGo1TWmRJKgVvJ/PqNxX0
	WkvKu4EpUIA9Au0YQMOdjuMnzIdzK3OUm7Ao9CJwza811AcScjyXLpOv4anlFRgH
	EEbESB1SeoJcX/VT871/9oVosAh2SW1T0fA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjns6nn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 17:45:50 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6803d3bdd31so3023839d50.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 09:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797097549; x=1797702349; darn=vger.kernel.org;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=Y2WCtjvjrNjyyDF39CdHikCvpBqcJ0UR+Wxt9zFWjIWlWeBLBNZ9L4LU7o2TYSs1Fn
         ds3IOuSOuxlSk4DJsMgeAA938LPlOa+Ur2cRJsxDMH9Te6rFfkDxj+FYjUhMPaMRRGaP
         nOKMV5UH2yyX+sifGtf351/op354Mwobu6DMufAPwUCFHPYdaeYafkxMrbc59cB0Gqdi
         so0pM34dpp5x/ZI4pBsh5ymfDVgxS8u13gC2MghiUDU2Auqls30UPTNt2xFekh4AAgYc
         aruCugg9UUHUH88yOQaI/9iI0KYyAFbMkVtxnarPblv/xzmk0K9pB/V6H+ZQrCMc/mCo
         TBBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097549; x=1797702349;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=sbQjrB38+WqaJlp09lrTj4eD6iyOJdo0BGeXtV+QybG9C1JbOPHiMa1foMMKnPyNrF
         en+RDeUH7N1dpLbDoRxpuuDmBYo9uKTeZ9Uf2Wx+yB+87WJGcLASlovIhkOk22gH6u/c
         Nwzo6c8Y0x4MtctiDcG1FBWOZpCZ4eG/UrR3sqPVrgRORnGgsKxFe2xwZfA4cnhSr3Do
         9E2ZL5Sx9obNpvHKjy7FDgoP2It/f1anPxjDD2EELDjQgLCEvQpJQ6O/xfbFzjJP7VeU
         U3mu+oTFhELqa/Ch+Pnja9J39OIlm/7Hic84gnqjmgex8UzOs+itrgbDHKrDkjmpMTLl
         zkeA==
X-Forwarded-Encrypted: i=1; AL+hErHttqDxq84s6O+00JjnLIE1abtCBf9GnKwihdLwlbycwxeGxjB/hVYWYPIje/jjk5mfHZ8QPUUz4MPF@vger.kernel.org
X-Gm-Message-State: AB4q+uGxg3NwQrDra1Y686aH5/1ciy23I6uGVexhT/lebOEYNTOkF1mb
	fodlEtFiTtlqFIiSRbU8+PmBBReCQYZ5t3JL+lpN4Hkje4EiaM5vUqET961LDLdFPzivuN8r2r+
	h4x0+16yN1/aCPn2ByWvZIBI21XA2Uxebj96FiZV8jZXz0g3mYgxXeCb0b4RtGmQl
X-Gm-Gg: AZFdTZdQgqW8cZu+KmYVcwrL8Nl2AKnhXhGpiLOgYQxJLpp8pSJYRFXHHCAf/kzKY6K
	D1Y0LZK4I/fAQ4sxJF2Q3MZIpttiMLo/OA0/zmvtzH8t252fgd3UxBhdU0ksR6RGJ8vfOAP8K0O
	lBSOyLJdTfWIziLuuqGYaQ7efmIQjCFBoOMc9x/5ZkUj8zXOeZngNYsD1eE1JDdnZJrBNq+d/Ah
	WiiphDlhdXQJgfVO2h/oiqplKkA2NuFPxgQc66mCQlYNRTjQPexE2jA51um6BIm5TjAfRjpr65k
	vqIBlS1FUQgRDPSEAeU9DfyfXFgsLjx/SW/rBWbALtvvhcV/yK4sWR4vPt7sdgSkrBXkCcXE9oS
	b530u9tM3su87HoNpdNTCZDTnVoZOulAAOxspsyBaRhDIvxEVTxhae5dlwDILKf18cvbtJb/cQk
	Lo0nVh+VnZ+/DI7cMs6bR1wx62xpDgdhC4I9pJIV/tzIp3
X-Received: by 2002:a05:690c:7488:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b777466fa3mr6427767b3.19.1797097549031;
        Sat, 12 Dec 2026 09:45:49 -0800 (PST)
X-Received: by 2002:a05:690c:7488:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b777466fa3mr6427657b3.19.1797097548501;
        Sat, 12 Dec 2026 09:45:48 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b7fac42sm3616127b3.7.2026.12.12.09.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 5/8] arm64: dts: qcom: hawi-mtp: enable audio playback and capture
In-Reply-To: <20260923084627.748920-6-prasad.kumpatla@oss.qualcomm.com>
References: <20260923084627.748920-1-prasad.kumpatla@oss.qualcomm.com> <20260923084627.748920-6-prasad.kumpatla@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 17:45:47 -0000
Message-ID: <179709754712.1586321.16604995993781061279@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfX4H5pBMN3BnYn
 2ZfPbcjLyP5QNl5YhDcoifzcUFxktCtGZL0N46J4o81cT9msY1UjHsUbjiWsYF2JMdQOEGBs9Kw
 HRMH/KyFHXh2IKmbAIw8FQCR0oByqP8PGl2GhjXRXMGZl1xDkj/UaYGNybqqpNWEdzfbj5GQVxK
 SYJFz0PdyzMEL82alrS0/7G4owR5q978/CFClJ8DNVDEtEXTy1Oh17DhaD3oQvb05bkFms2YwJV
 X1STpxVmxdCyUC5IN6JELAfkaSgHAdHOdcPUVf7Kxz8Jr7fNmpYP7nTc9i61AO3s0skr11KA13G
 IYaN1TOsm9RGaFHbTuc3Jkw81pZv/Zl0iJFe86eGTnPwGZa6tSV7xRyQ0AFmdwaJ5yXbR05N5cX
 ceQKX4/JynlCy7ugi3Hk1NJJ0xnuxZ3oVV8hA4iYiXI8hFKYQEjAc90FiEFu0AlbOxMsEmb4Y0+
 wYuXtXodY1YwUY/BKMA==
X-Proofpoint-GUID: uWJ6aLRr-7YHYUVFfmwVrtidWvMx-1wL
X-Proofpoint-ORIG-GUID: uWJ6aLRr-7YHYUVFfmwVrtidWvMx-1wL
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1d884e cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=sOnDfXEmMANyBQqeG2kA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfXzKJpxMwBxI/H
 9SCm10zpeb0Eu6Wnaf3RkGHznpm/y6XXaJvNs8bFQqRln4CtngRtTxkT+uojlr2vV6J4Tg6tMUi
 u9T5O+dSph17mpdMUSs5g/7oEAKUJxg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120070
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
