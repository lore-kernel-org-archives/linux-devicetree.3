Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243122;
	b=YJYoa+KM99n/fpjgVPClt+JNiA4TcDVrdVQQCidE6XdV1TuIxPhArjgWf7q3RWdyyqYB
	 Dbw4ycUri4b5Iaf90lVGwVFTIW4XTlSZEifxPr123Zgsbg2nb8SbQo1Nx3Z7uS/+qCKjx
	 mBfBhNopCeomm8pQi6zvoYjSMZ9TepX9XovnlCDLeAbdNffoPuVIKWa+wLPMgS0nQBz+B
	 qCB0272P+e793NT1xB0o5LEDrjN1UjsJxwJlnvH+yXI81WMoErlRjIJJTqKjbksIIK7iS
	 yLsU8z/v4QdqFsktlNTK81m85+Z4MOnB8Z5YbiLIyEOtKeIvyEFjW0fz8Jrd2BA28PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mSfD+GmcAD5DFvUEJWulba3/JXR6B/oyuPu6JtQ4Yjw=;
	b=wRDefDmD+9aGdmMUeDGn4grqYld1wxtASWAUCU46CRKtB2M2nsA12rfCy+Nz5wxRf9Fs
	 N7r0W4KUwNK21++jyetLo+nPn87cxUluyxgDowtqJTTgKCoEANR4IOtZSVhfPDbyRcA8p
	 rQMCSmoyzWwVrhMSo6rBoPA0eOSyCMF5+YtsbZxRG1IXal/T0xNhOx2mObZNCqI8p6kET
	 t1NAcxdsE/fdnoyzyEZW6ZpS4yYNuI5U1omLCLSMUakT21F3Y3dzlq8ul6ZjuHMgvckBI
	 hXTzSm6gZV0NA+THvq5w8xzRAD1ZzPocG41z8vMu80MNrZD45Z5ldWqwasRHp/AR4uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aq3dJ0sC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TUB52ZlU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEC8606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aq3dJ0sC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TUB52ZlU
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8BY501569082
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:12:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSfD+GmcAD5DFvUEJWulba3/JXR6B/oyuPu6JtQ4Yjw=; b=aq3dJ0sC95VEy9Wx
	7OXxFzeIA3hIL7q4OszodccC9FlSwTKe3Bu1K6B7wJVarRwtFrd2kaw+c/AqdO6z
	Kj7GyKMXU8Kza79wARwDpcQc9hgukg4WPgQAjJmA39wI3JjO5BpRB4IR+yMQ0r+f
	nkEuwZU7eyzxtj0sAdmNIUZCv3hpvhBkYQo30sG3EKwzv+0Ve5FqGQhmOwcZYwLq
	X8ZsGQvB8OeYRaTj2eWqBm9zdwTiXTlung+T6YO4zIv3RgqGwUmQk96ylgWlTIJT
	d+UbROncHs+KzEsJr6oyTuhZqLQRuVxv6nqh/g8gFmUp7BLjaBWE1Cb6XcThI2tc
	689wOg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0fvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:12:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so10663251cf.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797243121; x=1797847921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSfD+GmcAD5DFvUEJWulba3/JXR6B/oyuPu6JtQ4Yjw=;
        b=TUB52ZlUAzEUrcUD9kEJ2x2TTbhLgih0hp02WzqhA5oX5eaa9O0DWDmq6jahdIhBNC
         JmQ1qPyN30lPgYeTrijfuedyZ61cG4LqNMM2f+iIiMOXDQSaexFDdGjINADTxuNF0TPi
         bRRB9Iex2ddUzmmIBvUgaWBywKljFOtjUG6qAVbPsqQExnxcNtMeYepGy9ES28u53Ow6
         iaEN22f1AGPh93A8UE/nT5l/byMEoNYAU6do2I+TwXv8oh6s5tETvJGispkNJCnzVYf8
         dODQdRObDV/2hA2gwUSjqJEg7Ts/gghhemWpyuNkgEE1WNtYQb4IYYaoROOlR/jfN+u/
         NJ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243121; x=1797847921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSfD+GmcAD5DFvUEJWulba3/JXR6B/oyuPu6JtQ4Yjw=;
        b=VZ2nvsnHSzViWPYU/rOSrhK8SZdu00j2rDA03qdMaNDR6lFWEViqeoC2+gh2lW9/SF
         RU6XifsRVkBd8+RxAjoImLCqa4hVDK06sXQG0nYaI5zUWEtCnw8z1WqTKO1q+hBJdxaU
         OEZCii0G8u64e8vDmDgyB+MoBm7P2SJfNUgJWdxZG+dTiXnE12Z70nbtsPu4qELGslrt
         hujMTfgRSoJHv7+PA+nKw9Dyj8od2hrQdsDiUlSnNss1JeWJqp5AEt7P/KzKj29awv07
         8yOCdlYyBZ3gPCZ4j+CA3Y0m9fO1mcxUHTy9uYqUaaVsihDer00gs4KIt/rrJQKKgfag
         nYoQ==
X-Forwarded-Encrypted: i=1; AL+hErEqQReMcQ0GyjW6t7UYu4Ycea23AW/9tQiTok1ygoPTB+hLHXB2W4VftDVQaA5Xoysulf6O1xQrWgx7@vger.kernel.org
X-Gm-Message-State: APuU4Z/1dnrygXDasamiZEXfb3tNRtU/Lyt/y6qeQJv82k6mKW4qxB5f
	sxSmXZY9xZ6fg8gntAlg7FsUJ2uH1yC5Cqq7MSKw4SDeZ2N9AZeZwv0jOETYi4sBruLKcWvE3fY
	2pE1zfYRsxBHB50OKqoNRhQ+zxbAgw8ogCuSE9sOw9rlZTjtDstGJeIa0E6jDPD7f
X-Gm-Gg: AZFdTZcG7lLYOTfIJ1wjPWstdceJJ5T0S40w0HERGLh8k52NfvIQdUmBKEoDWexbu30
	KpAcHVXRQuGatp0ZD1cNZwX9i0woUy5w11T4Rk1y4oOLPaFwbJJRdGSozcjgArX29QxPD2Y9qXL
	TxxTmVY75WPRCzCLD2jeCBoWGOe1BakKBC/Bpg97QN44ACDOqG7u+gkeG4Wy9kogqoJC/BW9t1n
	2u798M34dbf6Dl23RiKPQ9b4ifWZZhP4UgBLtB4SW3P3SoxBvkfQ/LRJKzLsdyxxmSYbNvhGMkv
	s5uE4HuSbGr+ntE09fe8njk42lBw3O4dcknbimIKEhU0gVDSOZpHyeCh8bIMvnzYNrdxPMzs8dX
	ML/StZWWfnMeBxHBcYLqbeE/ijoQFsgon5Yd7epTUl1vl4fsnZVRvPPawQmV7GpjSBuBah7+4
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr126086871cf.2.1797243120588;
        Mon, 14 Dec 2026 02:12:00 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr126086541cf.2.1797243120094;
        Mon, 14 Dec 2026 02:12:00 -0800 (PST)
Received: from [192.168.226.133] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe364sm156993266b.76.2026.12.14.02.11.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:11:59 -0800 (PST)
Message-ID: <f2165cb6-61a4-4387-94ac-023eb2e61082@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:11:55 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable
 eDP
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, dianders@chromium.org,
        neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        tingwei.zhang@oss.qualcomm.com
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: dYZiFukr4SWg6-iUKIkFqDMwaAHc5r8N
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fc0f1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=G49hyfSoZsOx8YbeFBUA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: dYZiFukr4SWg6-iUKIkFqDMwaAHc5r8N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX8pTZqM97oK7P
 xHSthzdhlD33jEEe15bMP7q4gqzh3eOPxElbpthIZqPHqTEVCsKOPr47t2DhKfZ1zLWtPHuoRCP
 X7Ivh5q6LhdCYPNeAWzm2DJxDLA5i2jOXTf4kMeTna58Iht2AIHfV07fkmgDt3b5A31ziHzUQI+
 a3eit+u+nxtvRKVfwTqutwFz8AwTyW2NNuGcG9dZWZFKEC4xF0L1R3YlmvUQjBkfoffzOJ850Ms
 N22y4SYHOE5JZ953+LdnHWVZ2NgRMeRhviQkLnA0hk4afMy2H6G+8Q/1aR5Ysomv85H/whD1Sli
 TtD6cQ/pN/Oma2sCEb9BKPMCN/k1ULad4bxVG7eNIguCX0ekXrFB+dxV/2ih5O8vgYpARSrQdZp
 ezjYytWK1rlNHqPiQO3fo6C6H9IL57o7aHC0u8F7dMUNQmF8W+gWTG7KEuh4YHo0McmLF1CsuDC
 q2XiTKQJV5KsBqueFtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX/Ob3lA2vj+kH
 Mn3qlPlTQ/VPzmLAh8lVALj08aJvWj+djFlV8v1xI2eh757Gvp+NbzpFTGIG04iuar1gf/+usT3
 oCIgIRDgIQQXVl5zcfiraUWt+vAxyB4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140040

On 12/14/26 8:17 AM, Yuanjie Yang wrote:
> The Advantech SOM-6820 routes eDP0 (EDP0_TX0/TX1 only) to a Chrontel
> CH7513 eDP-to-LVDS bridge, which feeds the LVDS port of the COMe
> connector on the SOM-DB5830 carrier board. The bridge is not described
> as a bridge node, since it is controlled over the AUX channel like an
> eDP panel and is handled by the generic edp-panel driver.
> 
> Enable the eDP0 controller and PHY, describe the panel limited to two
> lanes at up to HBR, and add the supply regulator and the PWM backlight
> used for the LVDS panel.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
