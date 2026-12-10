Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929337;
	b=nqOv1zq54/F4GHf2E6bYdJj4PjvRAxu5N4CTB5KBMyCrbdKDZ3SOfv3UH3kr5vi97YCB
	 1lg/K/lYr4xgd5XOnqlJrSTUyqL1j67CkrD3nQ6uRUgqGtpRXoLMJEddHzJn0F/T77pMK
	 krbzZKk35h0v7xuZ9r8eWQTzJq7qDpSSBGc18/9XdJC0APnOjSnfSeLXulx76s99Xnm68
	 Tx8aobUjxrCQ2qyg906GAEXmu6kYdxJSm7L3LhqFVOYVQuT1+bUAuvIKAHpuCfkamuuCw
	 B6kSIXvyJlOX3MRaxCY2qMJGZX48/43/03KSzXGw3VcH4hpaLVLebs6K4Bbe5R/BOMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t7q1Us1Uu4Paep0WrYyDn9w7xcuCJmKIaUsiV/eButw=;
	b=bYT/DmjK0H/L7EGH6eWY3t/1IBiaHLkvNYqeb85LlW5fY/XC7M2seIfKr5CzSIUXVW6e
	 WO6XheSoJL/IF9/Ag2JmsTGdWVwzWO0HnJX+JvmeHzmCK7iaMQ6LUFzaJ6m4hwpUTVEc/
	 2utj5sqVXveSf8lMS1fiuGlw24I0Az9mE3o4/ZPFUIPRhSKoBif6L9w3Uveb5yxkuW9Bu
	 l+UCj1OuJDrOLhWZJzfPlCcRyAA8QAszYTgioMAcsMgCAdc7lTrEojvtZ9DWC7J9R1u5c
	 60DwfLnpCC8yAeFHoBAxo9yP0rYkmgkZ2xd8b5l+B8tlr/dW9KMsXJRUMF/T5dfd5jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e7MdVC7w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R9UZ356D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F4A606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F4A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e7MdVC7w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R9UZ356D
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIAZo41715497
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=t7q1Us1Uu4Paep0WrYyDn9
	w7xcuCJmKIaUsiV/eButw=; b=e7MdVC7w6K2BINwlzxAHckZ6i7jgWH8EqXyBXI
	cClN4ScaBT4/pUfsr1BtI7S4bhhKXmW6kAXUi64TDJpGZh/X84rO8Xx1kpLnWdQv
	KBhuKK5urIGJ/gS/i11UGSF7ee0PL02cZ1RV9ToiCh91GHmnt/QXpyJUZljVsfjH
	G16gsekPkfZWxETG2HJs2BwZrtc8EvyzWSD3UUpUKIHLHuOcQYl1hKaHSyKd3vin
	geAB1k4oO68/N0SMkE+ep5qwNM8+DNCeiFlog5qzIClrMpprS1xsRf2/mIdPuE5k
	1PYdz31LWgiqU1LoJDIeqNVAXNdPtnmjyuO72R15y9Jgtmzg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd9pqv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:02:15 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso80289a91.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796929334; x=1797534134; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t7q1Us1Uu4Paep0WrYyDn9w7xcuCJmKIaUsiV/eButw=;
        b=R9UZ356DT7EeRC/FcshwtzjPrEzDrw7QiY7h8OkpD/9fW2XSMGNPCTiR6y+fr/bLjo
         kK7jFh1dp1D4cpGanrYEJzJzdNHb2GfeSQyrHC1k33WQyk8GA+zkFCGzhys6QWWCh9kx
         x1jvhi+IoCEvES18Mbqjjc+GsIkTir0OIN27iBAQk+YXhh5p6eUtnE5yJrdoJB4ED8Nq
         t48dt4VUNWWbsbYFZOkU0BxISTExyZuyV/YAjUD/DkMawUn5vCJvDSGyBWMuPcrIunUk
         9eYgK9/NA7P6tI03MaXmd6iBr/NNZ5Ptr2A19gvHGjo/vS1hy0kGIbL6xSTbqbr2OGDJ
         SiqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929334; x=1797534134;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t7q1Us1Uu4Paep0WrYyDn9w7xcuCJmKIaUsiV/eButw=;
        b=qf6R5u+2acX/OPaoWM0NAFiggI3X1AALNtIBS/8HnsaVgK1o+FyxP+s5EYYlaB0AuK
         gWw0Yq18kCoI+Rjo1AZx5rzX/ib+SlSwr1hhvmI2OW44qJYfWd8W/kLkzJk2F/f8SKs4
         oUfTWldR0nSjbU4Nm1MegnJmHXPQQWcCrttwRqU9HDHdFhabPN3Femzm3pcoR6tNMVVW
         SvOXrJdF2U4jAs1u3GyZ2znujG37n8H8yoapsqnimjOAbmLNg2/55KlN+6Hc0g+uCFsk
         9bF32635eFRsdaE/lS7iqBZya/zkUJbNTREIRFWArzPUjqehdTDq/APku7+aTSK4lUK2
         fA1A==
X-Forwarded-Encrypted: i=1; AL+hErFN2NPSgqb1c4Q0PQWXsxNfznBtrI/EDJQ/NtX4X6cHTg1W/kpq9p1Oq0P2Rm341LiG5ntzTHA8/ynN@vger.kernel.org
X-Gm-Message-State: AB4q+uGB6UV5HodaKbJ/MgateGx98MlIeQmi/AxjWd3an71jO7N8eLK0
	1+amheG3xp8k4bmp7vdiGiScx0v1pLLtkmCUgHohrDqYwOC4cHqqNfyqUHIN94ekoW7rlr/Mxfy
	0ZDnCX581EqKEkJxj/T+plnRXL6YfhMeBAldd0QXEus4Bv5VoQFNm0LvCXnG3gUEh
X-Gm-Gg: AZFdTZcZykvgDA07BZld7X07I1KgZV4RoTzLfrwek8r1vPkCnWL2dYNyfTNMD8KBm8j
	6lhrFW9xGOIFKDO17Pzz8gvjQetZ53cwEazX/GvcGonqPSDy+/kBnHjZY/Gq0mXwMMPDXPnFmQO
	8kSQ8IZY1VTN+CsQfPb8JaDw3HkrnbL+5mChIV3Q5UEvs0eRNIxIBLgGvPmNyisbolgCirP8nI+
	QGiyUdOAflMPzbucKXhU3+3PdBcGO2Lg18XHOPA8ya/CDi/v+inlaS1r6wGw8Fd2dvhSqcc2j0z
	/jSXNwLe7KVq2JnVTofSkJEt8js5Tsfzg2mZquaSMmQJ80Lr6Fmi2NOcpTexblCNTtX7pnUwAsj
	VyiS5yWvpEkWJy1v/VN2kCJVFPts+Jfj6K5rVRiaXIc8T48L3MQ5vauTizpg3niIQPzGA19AFdc
	9Fhy7jeJs/NA==
X-Received: by 2002:a17:90b:4f:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3b8ba86781fmr10232a91.38.1796929334037;
        Thu, 10 Dec 2026 11:02:14 -0800 (PST)
X-Received: by 2002:a17:90b:4f:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3b8ba86781fmr10189a91.38.1796929333510;
        Thu, 10 Dec 2026 11:02:13 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b99ef49esm161497a91.13.2026.12.10.11.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:02:13 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: eliza-mtp: Add audio support for
 Eliza MTP
Date: Fri, 11 Dec 2026 00:31:45 +0530
Message-Id: <20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABr3GmsC/yXMQQ7CIBBA0auQWXcSwMZAr2K6gDLqGG0JtMZIu
 HupLt/i/wKZElOGQRRI9ObMy9ygOgHT3c03Qg7NoKU+K60k0pO/Dl9rRLcFXtBIefJeG9tbC62
 Kia78+R0v49958w+a1mMDte5fbvyFcwAAAA==
X-Change-ID: 20261210-eliza-mtp-audio-8003bb289499
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796929330; l=1239;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=uqsdBh0HQWlmizmP9CO770ysIRQBnrrnNBqwrMIi0Nw=;
 b=vwX97KzjRX1ZteRBa2WqsM9I+QE3SZrz8f+JWBn4DShzD/wdJRgSuttxXTNCmhS167xoHNZSv
 pL7mTXMqFvpCtR9VfNPXGr3CdauE5qD4HFHCrYb8yk9bODRmfvrYKaM
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-GUID: lqe1ydiQcQiFCNh4cTixCRFHY7Y_MQGV
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1af737 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hx-wbkGj9jFOcuEboEoA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NSBTYWx0ZWRfX1jWDQ1HIEMot
 e86/hAlsmw4u6gd0Pkw5KgBI/ZYa7LoSp93APJlgWHV4bC7MdxZ76kVURu5stvXJyXsUWETw5Up
 xALJn2J9PrUJDTMAX5sHjbznL/bAKB8=
X-Proofpoint-ORIG-GUID: lqe1ydiQcQiFCNh4cTixCRFHY7Y_MQGV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NSBTYWx0ZWRfX3rl64W6Xqjs8
 V+XIfr39H0OnxefW+14nQSIDEduviNDMILNweKnaBLrptrzPM+KqzwUgJfOJbJ/sYdoKTEW1quX
 lizEB3of2GHp8eT/fr+2PJbD22DZPvOkKKVHII9J8QKAbMkbSAD/bRrRpHAIdS4dWApAH7Dba9h
 7I8xNnvU09teqXNBoLlHpU12Kk3TJbmWhxTSTG6JsN5pavjjsV5vGtizQDEwUVZ7tu/xFL0KY6m
 5NnEcssNrm6+xHYMd+/fX9zfKuO1gZ601+dkVC9Ua2DKAPQiIGqjOWdBG2R16uyNdSv9CxLdyZO
 HtFPHDSzdzuIzNute9c9/EvMN7zAR2axluHgsc5JMHCi+U1IS56WJ2jtOuTRIsU72pZUQwUpaL7
 uFxjcxBV10ek4IBItoda1uIIj+E1ZRbrp2XjRpt4Zakset+0EFp4Z4EIgrVk5a/rNhr2tJqFwdK
 RVLmWSTnkoTMfmwBPGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100075

Add audio support for the Qualcomm Eliza MTP platform, which
features hardware similar to the SM8750 platform.

This series introduces the necessary device tree nodes for the
WSA8845 smart speaker amplifier to enable audio playback, DMIC
for audio capture, and WCD9395 codec to provide MIC-BIAS for
onboard microphone capture. It also adds the sound card
configuration and audio routing required for playback and
capture.

Additionally, this series adds SoC-level device tree nodes for
the LPASS RX and TX macros, SoundWire controllers, and LPASS LPI
pin controller nodes.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

---
Mohammad Rafi Shaik (2):
      arm64: dts: qcom: eliza: Add LPASS RX and TX macro with SoundWire support
      arm64: dts: qcom: eliza-mtp: Add sound (speakers, headset codec, dmics)

 arch/arm64/boot/dts/qcom/eliza-mtp.dts | 235 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/eliza.dtsi    | 158 ++++++++++++++++++++++
 2 files changed, 393 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261210-eliza-mtp-audio-8003bb289499

Best regards,
--  
Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

