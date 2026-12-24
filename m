Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095747;
	b=p/y9pG2nDcnTMiuWrOXA3jcj/s8LDS77xUfItUdvPoSsAhZisZXw/D8xH1Grbc/DR/lS
	 4JbNBPGTJsqHFWP6cdNSsEgXLF1AV9nrAnShk3mn/aoVqyyNG8SnOJEjcppcTtOmhKTgK
	 4SSP2tpvLQIbE0cu+WjLnQgRkYVf1O0DAjzlOJsWpMt9P84bap/pvu8R0xb3tFFIkR870
	 dYZ2xCVXJcp7R/gGXIEnESzWkspTAMItZCbizpKDR+rjpU5FcFX0ZP3RajahDLhoGrUt4
	 25qpv92Wj6xjE/y07x4vrKSV75YCKj0ZtwU7EKtEmk5/FIZsOkIC3o8sZ9jaP+kFEYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095747;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E1dv30m1MXoUP0f+wHdZZvxOkWOU3Tb6XAc2oQSlRZQ=;
	b=FOa+qZXvN4tjPKI4Noaa0AJe+4O+tJ2FBJ/5WFw+2S4zC252nQt21H3YjKDghSpnLmYl
	 gjwYQOSQmjXdrizoaba4XR0E9BXti89FbRhDtDJQwTeerVtcBqiARYd7fr+FiVVaxMczo
	 y0yJpzdxqJCPHOE4dzgPUI5H6IK5DLQrI1JfU+GtJUrSnrXjluqEjcqBY/Jk9/HzRetNk
	 Xn3yyqNzx5Y1qXYybg5w/IGV3YQI5Ze6eTf0G63DMkA3r+u8v3RcyogTtvuh8v0f+wn/g
	 0Uk/LCF1EGwhjD09etOZOKV0bZ8kmxZ9fuZpq8BDbAYiPkGPUb1ZFtYkV1idLVLlDTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lXowvvXs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFYrYRMW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F0B606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lXowvvXs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFYrYRMW
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SF5Z3660214
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=E1dv30m1MXoUP0f+wHdZZv
	xOkWOU3Tb6XAc2oQSlRZQ=; b=lXowvvXsV6gbw7CwwQ3w9hQP3o24pyZc9MUOic
	4UEonU9KelwHL09BAqALvnAthSyLqHA/iBpdb/iS1dBZr8xKn/uLVOto86+9H6sk
	/xOgba7932TWNWkz17Tty21RPrj78hzEVDada6Z+KmyA8WOmKGwGhA8fzhoAkQRm
	5MiFou/psEfwCyWKaNrrp0g2mpFQo9OGE8sdCKPSydFCajOYfhSpl45XSmx+2zM/
	i9V49RsCmfDpNgsn8JwOgpIXcdM756pEK/TIL8/pHGMbjPduziI4MsRfo8rLUyJA
	jMW7P2XloZ+y6fairklQlLhf4A7uEMswBjUDvZoIUqhAaQLw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcekmqj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:02:25 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so2260979a91.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095745; x=1798700545; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E1dv30m1MXoUP0f+wHdZZvxOkWOU3Tb6XAc2oQSlRZQ=;
        b=eFYrYRMWxD88fEleGaKrbMwfWOt/0cf6kt0s+kkDyu7R08IV2Ca5lxTEfgHtKKHQbE
         EI7tTjn9wXbpOGf0RdYdbbDCfpeS7cIJqqhq0+ouaPh6kh6sSCONzZoo+xGra87HJFTo
         nYKE6QVCzja1yNSTR3WXlYJc4+X5II6Q2nkmBCOtZskeUuSpQm2YjpGyIacidzzXeRM8
         KGwYOinv7DUYi9I9Z3w+ufJsQ2adXQYNiQJXqhKbzue/FbeRkpPkrExTYz2CNxfIZ+a5
         RJgBuW4zLJqz/zKdljFpNEvzA3fatqKbpP2IwLvTbqT60Lbq6AB1RrlQ4FSNRTVGV4lZ
         mtEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095745; x=1798700545;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E1dv30m1MXoUP0f+wHdZZvxOkWOU3Tb6XAc2oQSlRZQ=;
        b=ruuIiGojIfJ2wDTKnwLi92DurtzR46gDxJfxbniGrh6VflbNq47W2Q6BpLFUzfV43W
         zLStYxAXfz0PtsRKSRIV+wpn92Doo5xhYd5fbBdACJzqTZIZ3xYN5XdkDV/S7hxmOI0F
         9Lj5f+6SulQ9uI8L7OtlREfmolLdmtCwb69odCT6aUnKCBjjA7ePjDOjEYxWfCQbKBCO
         n2wO5SFX4tbEXFxwggjeQuf++cMy3ow+V57iyVXkIon3BsnJ0HNoVwj0eb3Exuy/CkrC
         8qLnzfKBTmyK3LnbjBcp/0lEp64/ELsvfYw9EjnAPCmagv/hV67HQH6yPmt4AFRGtteE
         WY/w==
X-Forwarded-Encrypted: i=1; AL+hErG+C1K0+k1m4qv2e2dM10v37K6QcwHpt+2nTsHaj4h+whjJNf3sGn3N7Aj3arQzMorlI37qaPGaEAEO@vger.kernel.org
X-Gm-Message-State: AB4q+uEe+AjVaFyvGHKepCTL4qLvZIimqX9RsaeDC4ehcwDOp3hI85QT
	h3ERRgnJeban7oXAr4IIytvys+GM8yyiOU9Gvl5tJbOh58u4PQQdvfXdHm/ImpxS9ZSfwQSTD+a
	QaElJaEHYt+87g3ZTAQz4n44nhgQTQER1L5G4jsn9gjZDhApaimDtkRhS8XfGIKrD
X-Gm-Gg: AZFdTZemXQFHQoaEqvDES7T5XpH/9vdjbaMOuf9QniTo99l8iUyAkgXv2dhlJMedf3G
	K+S57qKiBsURwB6K7B64pOdDEtijTbEYiX95kB8GGHJQLHQWPvFm74mQ8mn9nGMMujoI81wucdX
	qUJdQMQLT0kQXs43CickJuUu9BedGkyhiCOMyckXkq3MkXKqnqCajzUx/nfqMec+tD/V0V+zcWA
	mbrLdD8zqls/PGQ3E+rk6+iqqom3HLAxP3FIquSk80vZ2LIvAoImzw7GHsvtc4BkDqTQAKwh1Cu
	cphRa9ON7g3CwICwBu5xpdKAI+/Yuzi9Y/qhFTZXrNoDL8lWl6zJvyS5HGfseikQE4sljbCPc5I
	pyfVAGn8gYK0gDdeaWDTwLj8ITlGlkuDTvTxrFgFqSjMH7icR62K1IwyJ9uh35Ch3pY+d1eQDQ7
	Btlul9LGrqVtGQgg==
X-Received: by 2002:a05:6a21:610f:b0:42d:6bba:ed3c with SMTP id adf61e73a8af0-4306c77a7dbmr6341050637.31.1798095745330;
        Wed, 23 Dec 2026 23:02:25 -0800 (PST)
X-Received: by 2002:a05:6a21:610f:b0:42d:6bba:ed3c with SMTP id adf61e73a8af0-4306c77a7dbmr6341017637.31.1798095744826;
        Wed, 23 Dec 2026 23:02:24 -0800 (PST)
Received: from hu-raviravi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm13001120a12.1.2026.12.23.23.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:02:24 -0800 (PST)
From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH 0/2] ASoC: qcom: Add Seca sound card support
Date: Thu, 24 Dec 2026 12:32:04 +0530
Message-Id: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGzDLGsC/yXMQQ7CIBBA0auQWUsCk6ZBr2Jc4DC04wINo8aEc
 Hdpu3yL/xsoV2GFi2lQ+SsqzzLgTwZojWVhK2kY0OHsESerTNFqSRRrsokYnY9hOucAI3lVzvL
 bd9fbYf3cH0zv7QG9/wFRnkZicAAAAA==
X-Change-ID: 20261224-seca-sndcard-dce201a849f8
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        devicetree@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2cc382 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=BrPW5F8kOPuCRXxpyPAA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: gyko-O8jbax_JQ6aiFD8bpkitsOu5Qp0
X-Proofpoint-GUID: gyko-O8jbax_JQ6aiFD8bpkitsOu5Qp0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfXySNqpQqQ/5FL
 g/RDEp6Dvs5TO+v2L4vKmGq07irVlGd2igHmwxnLKKFMWy/ueQWxkjTf1fQam7m76M3wPkuQjUa
 JhVKFONxZk1NimP+3p5HdLb1tTc9Vv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX/9V7H1b9wVY1
 r3eZoFzzAsSuoJuHswjSy022G1KxfQNYw618mVbObkcuJwfi0X1P1xNkUIU24v+2aZGjl+BnxfS
 y9BEyY/oitHRoin7AsqhXzxhiZu4b6Krv7CR17l7MJIIBm0F8lp0LfK/rJFIHsIWCbQFvgwmiqp
 dpJZYPpAPiQdkxlL0wkfJZyqNEtr5p0IY9kZrIc7gqE2Eb+kjUFyU1GuN4q7D1YCuQGi4yrXkMX
 QNpTbloS5JQH49gNqThCWyeapa/Z0WfChH2P3fBRU8wqqg7umrSH1RRr1SpeBaFaXD9GaTARTqF
 q9+tdTRGQ9DVLgcuoSweEmpZJx3D5Cm4+D7op44jRDy6CRSMWikK6ZVj6201/vlkghpEseEHMyG
 GhtEtJi++W8W4SUbIsKvl3cGbrfzY5WkvRx1gOL90G4rNWKRPy2OoZMi2zba6inXDjx3WS4W7BM
 Wo8O2VctYUFrliO2d1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

Seca is a derivative of the Nord board and carries the same audio
configuration, so the sound card support closely follows Nord.

This series only adds the device tree binding and the machine driver
support. The device tree enablement will be sent separately, once the
binding has been reviewed.

Patch 1 adds the qcom,seca-sndcard compatible to the sound card binding.
Patch 2 adds the matching platform data and the of_device_id entry to
the sc8280xp machine driver.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
---
Ravi Hothi (2):
      ASoC: dt-bindings: qcom,sm8250: Add Seca sound card
      ASoC: qcom: sc8280xp: Add Seca sound card support

 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml |  1 +
 sound/soc/qcom/sc8280xp.c                                | 10 ++++++++++
 2 files changed, 11 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-seca-sndcard-dce201a849f8

Best regards,
--  
Ravi Hothi <ravi.hothi@oss.qualcomm.com>

