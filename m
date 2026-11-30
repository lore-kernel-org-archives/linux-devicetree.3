Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052323;
	b=Hu9cUEcc46yoK3YUPnuDPKaoCvHqrYQHRfuI/yQ9+Y4Eho6Y5y3pSpzetrP35MB7eo8b
	 Dthc/uw7M09f6b9gP3f4NCsVF2JXL9lfdyNbxG5DgeZkkqkgKjwdVLjZ5La/0Vpjs9qwD
	 qiX5yfWRh0T183MrSjG+G4Q0zIcvMfZDzcZHTk7M4od96oYtGyfzL5AVdNZj0sVmKS5Bo
	 YmEfGh8GEZTw25t2OgLHQh8YrVfEk5gN5Xcyx2s+D4+TZlIKl6Dz1FTiq0JKB08dZgwx9
	 hrb2q7FMahjRYTTi6NNVlZHI7SKHU7txzA+eon3veaqOGAaHWfs/VKamn8noyCMlRwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ev8rHEuwZob6V1b9ZOTBKuSMerI1xVgvw9fkNGbKiSk=;
	b=5GmWokSB1Ju6Us0JTDaTxaVlSMLeSm4c0P5+QHDMM81DaONddWqLazlr3yxF2Wz3Vpcc
	 Pl/1Ro6d9tflua6/sf0nGDJ9P6SklDJIkvX+IxZMgfK9SK9CegCQ6IiUtl0Vs11EOYJ0R
	 YrPogN790Pg5Uiguks8yR3BxSFqqUwonoClKtIlbiHuRYuCnJrf2HmNLGGVlcMFhjBfsO
	 JDXzPkYOW4p0KIg6wVxORoRGmpJzCqthlfKQ8H8nVBrGQ16CqjVTWWHyjn9ohOpvctC2t
	 ySJmQE/+vsRtVWPMuyEa66raf4O+AvGVw7MPq/3rKAki57gjWfwCH7d/Qm9F2Ub/zzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fUtSvAAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GAOofN9E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBA2606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFBA2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fUtSvAAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GAOofN9E
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8KsG2764124
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:25:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ev8rHEuwZob6V1b9ZOTBKu
	SMerI1xVgvw9fkNGbKiSk=; b=fUtSvAASxcpEcU9JQkb/UtD6tZZ82l8Bc4fvdK
	BhbbM8W5+UQwiF65mDHEfA2ZZDO+ih4hmCyYNHcP3bhdgxW5xYdRYWzufl0IkTzp
	WsZgjI3ibvelh//2mtP7lf6Ik6359BWUFDtgU7DWfg+uHwcdr142OnkkHQEMfct3
	uS1SE9BWT+n4xQEgNYQZfsZs8s7cJNSTiPcrI9fEbSK0cdN4Wy3kiMB931vdhkX+
	/4qjDb1bTlp30zd6/QQfadtD5joBqOY85EoduPDuab4+Ra9S1tmGvFz0lMgvZVDK
	VLuqiKqf+LLRuA2eD11GyYgSwtGz3fFFludI8r9jpN0TjCIQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsp3e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:25:22 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b2fb1f981fso131404887b3.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052321; x=1796657121; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ev8rHEuwZob6V1b9ZOTBKuSMerI1xVgvw9fkNGbKiSk=;
        b=GAOofN9ExJMaxpt8/ZbAtFNdAEQ4tk6anwRCziRDUYfRvS5AaUFCZ4xUVoLBEwah4K
         eJjigeNeq7BxTLwydtKTk4DzjH4yW2YmbCQ6g3V6gjQig1WJ7sxXYOUEMyS8GeOMq/wM
         /Nh9C5Er4Ny6DWpNI9LELzfrKE877IL3yE2trqjtJUWALL++3oJ2ZKQEmnk3fC3Y0XtE
         K/45a8Zt3x590PN5gBUSieDv8v4OFnNMwK11LN9FlD48LJl+d7pLY7Nb3sDEOmmUcP86
         GFlyWMM1euLOAFRsHWEDRcghbyU40EaesTNkWgJvrs1OedICnYHi2362LxV97FjJmoQu
         6CZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052321; x=1796657121;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ev8rHEuwZob6V1b9ZOTBKuSMerI1xVgvw9fkNGbKiSk=;
        b=ywIDc9vnPYSv1IoAjnIHqSzNP+9QcFbHZ++wrFjF3BbeUU5/5xPmst6Txjm7RqlglK
         h4gWYNMDSnX5R1Xi6ZHNzhkMEACQdQfzyu13UsFW4CqTbUgY4OLOSJP5hTg3icjXSt0r
         ZpbxIGpD2mFuKGWIl3yzJQFtcTecpBt7COdOLFDKKYnSlaNrNKoyuFLQ+RdrF1EKVzz2
         5t4mGIfYYcsA9Vp9C0CGfWf7ERF+5S5KDiR/1CdgpaYb5QMcHIMj3oIXRNFQsvlJ8S7v
         IfsbZGgU4pRQer4dr8OioLtlsCDU2WlVXhc4Iy8Nb+FeYaM7sAml9r9+Imzf6dS5WlVT
         yRww==
X-Forwarded-Encrypted: i=1; AL+hErEYnuynDVxM+u9nwX/aukk7Fz6xVnXWWsmLN1gdsc9zzfghCdcUyN8ZZhMtlJCrnkuYsejcrvTx9F6Z@vger.kernel.org
X-Gm-Message-State: APuU4Z+WUCdz66adGx6q4odG2IbGnzd1A59N+Gxg/V0YzctIhN/KK/+W
	PbX4YGkjnRGxCVNRKlbzh7v6DXrrRB5CYfZPn50XHqQTj38sfrA0VVq6yFUC91H4XEfnN0u2iiM
	YJKVEy+ezHejRCj5ia41O/2Z5KnZkD8Z1MmmqY2qZ4pnUTXXdTXm1Ch8AQhLkI+ep
X-Gm-Gg: AZFdTZc82tbEsiBingTyXoydUI62bPlPKeNc+TXJ+g21D66oWrJMU9YXbzI3JYgICh/
	kAI925XpfGsWHJlPp1tVFun3klcY1TwgPU7idOBS0ZHMdwrxpfcmRD1qHzmvUtexlFfywTfT1WF
	JXMIb9bAwR2effOgL9app7woPaqEvoEf4UD5knT0ICl5JKqly5a6PMDckmwKZrjhbKNvRKSM8Gg
	GlJ24CgM6m2TwadFti00lvRP/0LWsQ1NS76qM3YQ680cie08naf+TtxKmxbuzuiPvN8sTXjitcA
	lRRxMeVijq17xpnfpEYqaJ3FJjL3lTDfXMmmfAoN0LuJooAlf12y2itRIuOBfXOU5IPXzStTim3
	v3d3b4jDnpf6u2358yiWN6qlPkNiI3bzZHngWyjYUB8LEOJjd/dH/+ODSkbal4JnhZnVFqxxpAd
	yIw0vj+ch6JfDlpSsQLu95fD5V+nd5d2vBZh4np2Vq2hVAFRZ492TxNuD8GTZe0KQ=
X-Received: by 2002:a05:690c:4a09:b0:8b1:8738:bd32 with SMTP id 00721157ae682-8b52031c685mr122749487b3.4.1796052321018;
        Mon, 30 Nov 2026 07:25:21 -0800 (PST)
X-Received: by 2002:a05:690c:4a09:b0:8b1:8738:bd32 with SMTP id 00721157ae682-8b52031c685mr122749117b3.4.1796052320372;
        Mon, 30 Nov 2026 07:25:20 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm63615966f8f.38.2026.11.30.07.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:25:19 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/2] soc: qcom: llcc: add support for Qualcomm Seca
Date: Mon, 30 Nov 2026 16:25:11 +0100
Message-Id: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFeVDWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3eLU5ETdnJzkZN3EFEtLc2MjIDZNUQKqLyhKTcusAJsVHVtbCwD
 wotL8WwAAAA==
X-Change-ID: 20261130-seca-llcc-ad997329735d
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=778;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=BRTXy18DLBEWj2y8yzYRNJdrjYArNFRStqkUpNz8Q0c=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDZVexr7CT6nhFBJCjn+1NuJcNANY9gKjFC2fO
 6tMVMCDwA+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2VXgAKCRAFnS7L/zaE
 w8ozD/9ab00H9TZCjE9eKnmvE/LvO8oajWOpVryxC/zYD2gUdqSVgxXcfwhK2GKgKDwVb1vqYzm
 OqGl3T/7kO2tE8Gcd3fKtCez88HO9Fale1msnnn+Ji4DtjLGtFe/hXMWQinRjXr6yzoK7uL5VrG
 ahK2aOkD2U/IslTNHDmG46muureY9wxRxcT67+Orlm0Ycox4XYigH59G6ohULvSigNYGJzvrGp9
 cypPMLYXtYtPTr4hkV2y3J2kzePsVWtMOHbjwyVkjNKrmi8TZp3zVGTTqfw11UAEmv4846Bsy26
 SENwLSFFCSs5i0qM+MwIO+XHX3Vw0FcxwfkNeLPjrPn3CpeAyz3kLCHuum0ibXjLbqGLVtNEFxg
 BDZTmdqGWsqy9vSNy2pcyYiKKSjv2A/L6yauHIHVXN3YAagPfHKwIEczSAgh4QOiinFB5FcB/5y
 6g5i5hguCKFBH7+2zZJnt8Uk7vU9YcIfev6wpVmd5eiLKHEm8y9y/+koptOWgGpC7po4rJcegrh
 ElfNPjeJku40TZE/dnR0vylTxNL4Jeb/vAhIzevCq3QyLsw3acWhB+SpT0EKoqA1N77SyM5urUu
 2eejykmL/1cfnh0ICZblvmT7oxa454DUwLv+riawJPpW7tODsL553XbVZsYQjscUR0bi1Ukvc2P
 jukPpW/5+AnebqA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d9562 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=EmnG9ksW2TcYSj2vAuMA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: d_bWVqoEbIFlDaUa-SmuvPNCpJ1Ds3n0
X-Proofpoint-ORIG-GUID: d_bWVqoEbIFlDaUa-SmuvPNCpJ1Ds3n0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX3MooiX9n/9Nr
 HJMlZAoY4IdAq1tQrO13QjEDtGx2LIsFPKBA9YDz8gKR6gpHpBYjVpURXdV1lgnH1W75KGskuiR
 WrJtsesWNmsCB2C90aXs5KdRjGC/Wtc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX7tZ7QHRjrB5A
 Q9EO85/ZtQ2kXTNTgp1QS80m5Zf1339veiPe4MFfbnDbxbAeQTUD7snmLTATjCdQsViWJNHgUbu
 ELam7UoHCkA6YvVIzh7vxC64plnXKY5NVkzxrXUFKOs/Wsc3+RQZU4xplLxr1hWM8UMVkqTxFWd
 JZDAq/31B2K49rABrTl7de8xEiJQHn87O25/8PED3ynYCxkzFx8HmhL6jvkdkTx0HsP5mHWt7WD
 1LnJMJabqBl5ne6EbmetcFpQYtIe/+UIq16VteqV1pQvAp1+GOSkD04BStdDru3m1HpKyYS0xoR
 rXpyeG6u2j0NY7QrHqZoz+wvY47Z0cT9N5nHsevMczm02tCO1QC3cDjoIac2PTwHJkVwHKCsvHM
 3R98RJKGyUhrdB0i2Iipu4Lk+1viOwaNHxikg3zwgZZ75AmiXp7RBn5gqt/0ZY5TL+kght0ztwp
 atncQc4LGS1G7TGni2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300061

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Document the LLCC in dt-bindings and extend the driver to support it.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (2):
      dt-bindings: cache: qcom,llcc: document the LLCC on Seca
      soc: qcom: llcc: add configuration for Seca

 .../devicetree/bindings/cache/qcom,llcc.yaml       |  2 +
 drivers/soc/qcom/llcc-qcom.c                       | 80 ++++++++++++++++++++++
 2 files changed, 82 insertions(+)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-seca-llcc-ad997329735d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

