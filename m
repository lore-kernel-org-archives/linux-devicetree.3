Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448904;
	b=SeORsw53CJEQII5PMQTfUvKLqvOCCsFrqc1AgHJOcKI7acB3afEIpWE+nkrpQTN0mITP
	 CqO6xMigjtn+08nqJL9aYKgXFMF05hHUgk0pZtFF776fy5EUJnOz23jqgCk3FVpjtdcjH
	 5aSxPB9S5Oey1XtN8XdO3bMofctH0QTJ5vF7tVOaTzakXTpwW2rVxyMOTE+4U4mHjc4iT
	 k4nPoQgBFmoK/HKykTGV+uOg3C1JAzbzsJ3ASUXnNYDPMLoE01+x7MgykiEdSXyprkUPD
	 T4nxA4xrl/NFLhs9Y7QcMOaKr8xwobgdtDXtlNCcbUld45doCGO9aNqC9TYAx75hpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PGxVRKHqR/hN6Mk4IgwAzN0Va9nQ6sNGGHakrCfjXfc=;
	b=alWzUPpG0GcIOmNdD7Xzxbp7Zl07piuSOq4gcbmMDKo5lrfKAwZnow0q49j8yOrfb0mz
	 I+YU0QXfirqVc1gijIE6KswUo6ZCFctEEfj91rz4QRkbjPLZgJ2BJ5ndeFvrdBgOULR+Z
	 zbbYkm2oZAWmvAbPLjf7zkyDSbXhL0jNEYvHMRHkQpmSS4Knj5gD/Eg3oGzeQzrYoY0ZZ
	 l/T6TF1/s94XgaX43rgQ6W5n9DpQdh+43bqhrLxRoD3vkAL8JnJFlP7tLuG6sDkzJ3yOy
	 nivY8kbuvNOS4uUPsTdX6UEeadA0w1l5ZbmS9VdrTOtjXyXiCYxmhOxnt+S9T75P9jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JvmNRrfT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irLhEzgx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF86606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JvmNRrfT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irLhEzgx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGH5tSg053612
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:21:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=PGxVRKHqR/hN6Mk4IgwAzN
	0Va9nQ6sNGGHakrCfjXfc=; b=JvmNRrfT8tsPPauEEelYUDE+mzmx2+w31ovacW
	+vuAvzeCYuOn//sfRcZLGsmE1Wj9wW91yj/MVHclz/YJUqCtADjFDfq4I/93PnTd
	Wapk4xVQWiIx4FqIc9TRpXHJVntMug3YVygMlKaKxzj2QNTo0s0QLCZL7HgAGDO1
	I+epq2l+VMKofDVp01EZ3CCKjSt13s8KpDNO39whziisMWbtnQGh0EyYR06NJ9qV
	RldLkzPAnsukycj23IIhp+J70UrU0a6V65abEC9WcTKdhEzmpC3QrsY3iu5+b0hC
	l85pqrAjoDXMPwtpGP4btDpYUvUeNBOSxY/zo0nYeIuGidUQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbgk9m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:21:42 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4b82a62caso4632015ad.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448902; x=1798053702; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PGxVRKHqR/hN6Mk4IgwAzN0Va9nQ6sNGGHakrCfjXfc=;
        b=irLhEzgxBOnXsWKp1XNF8SOJS10ffqh4a02h1sR+YyjGRVvfQ4dB0HSpOtfqrKBzPu
         6eCsPnthdNhVhdFoXAbPq5sRfde1FgSvm6EisH9USzUhHQ2wenpopS0PZX2D7kNWr9f+
         UvVRjAZ+4S839eL+jEYrn5nxZBBIeaDkNZXUWBdf90EsY1q4YnEeCCpv+H0b11dHmw/U
         fw3/EJimedeUWrDfi4nAnWVWwp+6EEVmYFCyjFnhBjoxkBeOw1Vn8asz3FAzND9JNjCi
         7aCZKZhCttw5KZC1hZbUcczaUoPNxwnxAgzaMgntE66NWF1WnJxEc9K5zYeQvZvi0XZR
         gH3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448902; x=1798053702;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PGxVRKHqR/hN6Mk4IgwAzN0Va9nQ6sNGGHakrCfjXfc=;
        b=Sxjac3oeUP44mfl77sf0GYxoshkRLmCsMoAsyWoepQzS0/61ztcaC0QWXwzc0wE51s
         dg0HRxcMxM9CmlLSZJqq4if/Y1/5VglEvAblS5wqXFZ4vQG4mIoboN2IW2fZiwZ7qwwX
         hr654fNTh6FDfZPh4aApNKiGY94aIRAdR2nfIIR2JCfwPhqfkFWtlQSga2REA8hEDUhM
         kFhaeVZfDBSKqBqNQLY7NINoaXntBSLpeY64ovTQIAmd5XKdN/KwObGzzF0fPUOcNdgB
         YOIgUlLoq49M2+NS79DiuFQASAXbENLLfdk45TWl/ZwLd7oXYa6pesjy0+ka+FhT1IPq
         MEzQ==
X-Forwarded-Encrypted: i=1; AL+hErG4cuPf67etJRInEQUPI16now9UFRAbWxT3bn97tAtzVDfmU13gIaG+q48DdEDMnrJ15fF9tHdUCM36@vger.kernel.org
X-Gm-Message-State: AB4q+uE5FE+1f3eKgQFPZuLXzf384kzUs/EfHfVBfI/CoHihy/xF1dBs
	Q1yNa/uLy2+i7uVj5wM8bZbPJYWnQ6vMGp/hNXPEgSTM7ZM7QOofO/yAzhn6h8WASuULHmALDqz
	Y+VdNDOfK3kV/63bIeVuuCVPl7pWom6/lUxDiDLczO/R7vtJ4FiRstYmtb91ZWK8+
X-Gm-Gg: AZFdTZdAbOVmG9fLj2tV+W3a5BcjcMymIrVk/5CgPCPdXdC9DSvtynzhdHNqtN7pLYt
	2nYH1LkA275kCfvtsn+Mjk6Ou0o/gT96vgfDD1ZxdhVi7Jx2T4BsjTxseyW8nciUMqThzt7gPnB
	rDoqtw2M+k1/xWc/LXhOOFgW9v76a6FNXK+OFz37nkR/ao1I7DzM0FjaKi4D+2TvCAMaxyaxCYD
	bSrlPw41xC4/9fGwcDAShUHPXQ7H7DeGndEYgB1Ho/nb+QXiVXo6rBZtf3JvR8LQKJ+Ii/AofIo
	oRL3AWLEhpWJaEhdQRHswXWeuHtXarht+wxe3o15Cd6nitB4pvzmTfRbxIdURH4tnVmpStnlfnX
	+rfkipSRUKibBZ/a8P0CmGNaBjYYn29BqzICF1FuCtA2VGbVsXWowIRkDHmfTZ7VO7LJeCKNdkX
	qGdN9znM/ei6Q51bEvN4R9pdQbnLhuBYBPJIJLS7TQLxTQ
X-Received: by 2002:a05:7300:24d4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-38a545bb83emr4851787eec.2.1797448561535;
        Wed, 16 Dec 2026 11:16:01 -0800 (PST)
X-Received: by 2002:a05:7300:24d4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-38a545bb83emr4851728eec.2.1797448560863;
        Wed, 16 Dec 2026 11:16:00 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14919116eec.10.2026.12.16.11.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:16:00 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Subject: [PATCH v5 0/3] media: iris: Add support for mahua platform
Date: Wed, 16 Dec 2026 11:15:55 -0800
Message-Id: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGzjImsC/33P32rDIBQG8FcJXs/iUfOvjLH3GKMc9dgKSbNqE
 1ZK330mvVhh6W6E74g/v3NliWKgxLbFlUWaQgrDMYfypWD2gMc98eByZlLICgAU7/Ew4i7EkHZ
 0RNMRb0jlS9QotGb53VckH74X8+PzniOdxkyf70PWU0q40NvidZZFCzXfd5d+jHwC4IKTsI2xL
 ehay/chpc1pxM4Ofb/Jx9v8jcFEfJ6E87YQrnXCGS+9c9b7silbV0lFrbBYK6tFqWVdEbC50CG
 k8xAvy84TLI3+WW+a65gaRE1gjUX8U2dBJ/kAyVVIzhAgVAYq9PYZpB4gJdYglSEF4J2BEgHoC
 aR/ISmaNUhnqEQnybjKSWxWoNvt9gNRsI6NJQIAAA==
X-Change-ID: 20261113-mahua_iris_enable-8e3026a4a044
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797448559; l=8104;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=HAKVCng2VXjLxwMXdq3kk4ULiCAmKarKkdwzw+2WLZI=;
 b=ME8d30PbTqfDlTgU0jz0uWpZ4NjoMjkkwsXJyTiGLYaufXzG/+Bv7RkQXlS8wiVHw4cDlOm3W
 dTaGsZ2Kf/kDN3dQuvCJM+doBiX8SgdGZdWSnBVuIvbnjwhACklYkac
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-GUID: fcJQnRbhCALkv8dXodyF8mNoB49zz3Ri
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NyBTYWx0ZWRfXzful6qsLdHK2
 cSIX8X/atvwcAjJ76v8NxyI3gMf3OfljIeHfQ7160ByK7q4PcwXpjNdTeg/F27CVfauZfMjQTRp
 MK0JwlPTsdhKnDJqYft3qY69KThIo2Q=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b22e4c6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NlngLaH3A2d4KlUMbl8A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: fcJQnRbhCALkv8dXodyF8mNoB49zz3Ri
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NyBTYWx0ZWRfX4mY65hxUk8Ss
 wX+LopbqsR18BroD16IGT+bqy6dlr83UVX+DFtZcIMRuqP9g8YQI52qM6+3mpOHsElrAHVVNa6M
 TLf3w7XB9aL7uMHhTGr7QwkU55jWBAN7btSJFzMY9JS3njaZ2DUPicFtYQ2ZJjow8J7l0CXSFt2
 RCZimnYjj6CsedbHRL+qXZjJsfvdicXCuPm/eKnuCWq+lb0vOTB6fRDAcoRwp7FDlO/pffvXm4v
 SikdF/fX9qHIgZI4+ERS7iXHB3lMwGzpVGjUE1wspE9vb6v7MD6yS/UB3sEfwULzeLCF56piXNd
 APLUkBdo+ff43xy67gi2qChm8nTwY1OcGVUn7e4TEIBcNDRVEdRFDAxvRN3CSa7BaJ0LvluE1rz
 l8xBjvRRyJr/eVLFd5XiEPuCXj4FdOZXucm7mc5y50VWd2kEErgD+V5puUWfsj+N4tPt2oqKtfq
 kUrBj7epzeUPXttfP/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160077

Mahua is a derivative of glymur video accelerator with single core.
This series introduces qcom,mahua-iris video driver support.

This series depends on the Glymur Iris enablement series:
https://lore.kernel.org/linux-media/20260917-glymur-v11-0-e0c8bc914742@oss.qualcomm.com/

In particular, the qcom,glymur-iris compatible and the corresponding
Iris driver is introduced by the prerequisite Glymur series. Therefore,
this Mahua series must be applied on top of the Glymur series.

This series adds support for Mahua by:
 - adding the qcom,mahua-iris devicetree binding
 - adding Mahua Iris platform data for the single-core configuration
 - adding the Mahua devicetree changes required for vcodec0
   clocks, resets, power domains and operating points

The series was tested with the prerequisite Glymur series
(and all glymur series' dependencies rebased) applied locally.

Compliance test for iris_driver device /dev/video16:

Driver Info:
        Driver name      : iris_driver
        Card type        : Iris Decoder
        Bus info         : plat:aa00000.video-codec:dec
        Driver version   : 7.3.0
        Capabilities     : 0x84204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
                Device Capabilities
        Device Caps      : 0x04204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
        Detected Stateful Decoder

Required ioctls:
        test VIDIOC_QUERYCAP: OK
        test invalid ioctls: OK

Allow for multiple opens:
        test second /dev/video16 open: OK
        test VIDIOC_QUERYCAP: OK
        test VIDIOC_G/S_PRIORITY: OK
        test for unlimited opens: OK

Debug ioctls:
        test VIDIOC_DBG_G/S_REGISTER: OK (Not Supported)
        test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
        test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
        test VIDIOC_ENUMAUDIO: OK (Not Supported)
        test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDIO: OK (Not Supported)
        Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
        test VIDIOC_G/S_MODULATOR: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_ENUMAUDOUT: OK (Not Supported)
        test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
        Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
        test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
        test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
        test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
        test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
        test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
        test VIDIOC_QUERYCTRL: OK
        test VIDIOC_G/S_CTRL: OK
        test VIDIOC_G/S/TRY_EXT_CTRLS: OK
        test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
        test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
        Standard Controls: 12 Private Controls: 0

Format ioctls:
        test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
        test VIDIOC_G/S_PARM: OK (Not Supported)
        test VIDIOC_G_FBUF: OK (Not Supported)
        test VIDIOC_G_FMT: OK
        test VIDIOC_TRY_FMT: OK
        test VIDIOC_S_FMT: OK
        test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
        test Cropping: OK
        test Composing: OK
        test Scaling: OK (Not Supported)

Codec ioctls:
        test VIDIOC_(TRY_)ENCODER_CMD: OK (Not Supported)
        test VIDIOC_G_ENC_INDEX: OK (Not Supported)
        test VIDIOC_(TRY_)DECODER_CMD: OK

Buffer ioctls:
        test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
        test CREATE_BUFS maximum buffers: OK
        test VIDIOC_REMOVE_BUFS: OK
        test VIDIOC_EXPBUF: OK
        test Requests: OK (Not Supported)
        test blocking wait: OK

Test input 0:

Streaming ioctls:
        test read/write: OK (Not Supported)
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (select, REQBUFS): OK
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (epoll, REQBUFS): OK
the input file is smaller than 7077888 bytes
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (select, CREATE_BUFS): OK
the input file is smaller than 7077888 bytes
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (epoll, CREATE_BUFS): OK
        test USERPTR (select): OK (Not Supported)
                warn: ../utils/v4l2-compliance/v4l2-test-buffers.cpp(2223): Cannot test DMABUF, specify --expbuf-device
        test DMABUF (select): OK (Not Supported)

Total for iris_driver device /dev/video16: 55, Succeeded: 55, Failed: 0, Warnings: 1

Fluster test report:

77/135 while testing JVT-AVC_V1 with GStreamer-H.264-V4L2-Gst1.0.JVT-AVC_V1
141/147 tests passed while testing JCT-VC-HEVC_V1 with GStreamer-H.265-V4L2-Gst1.0
234/305 testcases passed while testing VP9-TEST-VECTORS with GStreamer-VP9-V4L2-Gst1.0
200/242 tests passed while tesing AV1-TEST-VECTORS -d GStreamer-AV1-V4L2-Gst1.0

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
Changes in v5:
- Remove empty line. (Abel)
- Link to v4: https://lore.kernel.org/r/20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com

Changes in v4:
- Move child node definition(non-pixel) to the end of properties (Rob Herring)
- Link to v3: https://lore.kernel.org/r/20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com

Changes in v3:
- Update mahua.dtsi to keep style same as glymur (Konrad)
- Delete node opp-table before overriding (Konrad)
- Link to v2: https://lore.kernel.org/r/20261123-mahua_iris_enable-v2-0-b1a16b16afca@oss.qualcomm.com

Changes in v2:
- Use iommu-ranges instead of memory-region (Vishnu)
- Fix dt-bindings (Krzysztof)
- Fix order of patches and iris entry order in mahua.dtsi (Krzysztof)
- Update to maintain alphabetical order (Vishnu & Krzysztof)
- Update cover letter (Krzysztof)
- Rebase onto latest linux-next
- Link to v1: https://lore.kernel.org/r/20261113-mahua_iris_enable-v1-0-b7107e1cbcaa@oss.qualcomm.com

---
Deepa Guthyappa Madivalara (3):
      dt-bindings: media: qcom,mahua-iris: Add Mahua video codec
      media: iris: add mahua platform data and enable qcom,mahua-iris
      arm64: dts: qcom: mahua: add iris video codec node

 .../devicetree/bindings/media/qcom,mahua-iris.yaml | 201 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/mahua.dtsi                |  76 ++++++++
 drivers/media/platform/qcom/iris/Makefile          |   1 +
 .../platform/qcom/iris/iris_platform_common.h      |   1 +
 .../media/platform/qcom/iris/iris_platform_mahua.c |  44 +++++
 .../media/platform/qcom/iris/iris_platform_mahua.h |  14 ++
 .../media/platform/qcom/iris/iris_platform_vpu3x.c |  33 ++++
 drivers/media/platform/qcom/iris/iris_probe.c      |   4 +
 drivers/media/platform/qcom/iris/iris_vpu3x.c      |  10 +
 9 files changed, 384 insertions(+)
---
base-commit: 0d9d0dbf2fddcff5859d623e90ca73c4054276e1
change-id: 20261113-mahua_iris_enable-8e3026a4a044
prerequisite-message-id: <20260917-glymur-v11-0-e0c8bc914742@oss.qualcomm.com>
prerequisite-patch-id: c790c17f7113da72001a1b83fa0dc0fb82e22760
prerequisite-patch-id: 5a2f89fdc7312d46f01aeb1507c3d179203c1357
prerequisite-patch-id: 1e1b6daab984b81b7ad83108fb532ea25345638d
prerequisite-patch-id: dc22e163717edf23b847a79af253c6b85bec58dc
prerequisite-patch-id: 2cc01cddaccf18ead1c1e2506f0182193afc1dcf
prerequisite-patch-id: a1e82173cdbb9c315bb6cce35108a7a4057cb235
prerequisite-patch-id: 4ed1c23d97cb438c917ab31f4193c58e3deeecda
prerequisite-patch-id: facfccd32a2f70f2bae3357106a3fe493b4c8c32
prerequisite-patch-id: 59bcb5096aef6258f4732dc8f8789c3e846e16c0

Best regards,
-- 
Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>

