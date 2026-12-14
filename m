Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259104;
	b=eBLH9O/o63TehOtItG/S+cg/17rowVir7OpgW3h34z/7MrukYC9gmxSEi34o/upXuExL
	 LA4MApAS1OFAJIyURds+Exxa5qvsND6HF/3oSDq8wrSlVcKfIJyXtYDIBGd1sBPYnnIUS
	 v7OCxrbBoCsQPew84NsNsSdf6N8G0QjU5pn7/tnUIkYZaOO/FGm1gL7rJcEPy2GhczZBk
	 Q3WMpikSSwimIOrCo+gN565r9dn60el//NBx27gQ2QHLlKu+O7KTIuHvb+V0tHCMz9am7
	 sqj2CuT4mdRgRrcc6biBOoSeXx1RzP3NAziPHrbauvPPFoTEFptOLZa/67cAAiPoiIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Yn5/M3uUzsRo3E0M+nwiTD6b30BjenHOYvd0cq2I53w=;
	b=YmvVioxoYHyChfUzlBQrk6ijCUg+unhPt1Q4io2SdfwipsyoCLWVd1QzZuKJWEqVFXNz
	 GUtURaoymjWloxqviHhtdEh43yJgvR4ezLRW7mnW8uXQOAiqF3GhiVIciNPyMw3vcUYWg
	 QfZYG8lIdMyfw19ZHkY4GkjEBxd9k/6VGIznc2CVpE9/QdeMesDRIro55cgzOgzDccIfW
	 IF9+CcKBVVNwPeMpLGHOXrNVyst2yxTK5ZEv7+iJ4bKFvEVonFWx+Ddyl9MvQwhl4D5t+
	 TiYQsu/CV+qdewqoqRiTV+TZWxN8RaA/IlYsgkN8/Tgut62f+2zPP23F7rXOJHj32yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEgYlsi7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NDuE8x4B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7A3606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEgYlsi7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NDuE8x4B
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjsKo2324252
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yn5/M3uUzsRo3E0M+nwiTD6b30BjenHOYvd0cq2I53w=; b=MEgYlsi7hhd29pem
	F+5VklKOClqxJwA/3gj2wnSCXOZRWjnWZaD9p5E/5an/EAEHvr5E3UQkuTpnrE+B
	3YuHDikjwep2zpl4I8VfodZFP5onw6hD/c6hv7egmiL0MiuUZuI9Hs+xfGT3siN5
	L8wbxg8J6aaNHl6hRMh5sn/BApWUL8ON6TPOfzTYb2X28YYkg56VaXNlQ7p8+vi6
	2Uorq/2/472Sgj4X3ChIwS05iDpfC3Q3M+BseECth6UMp+jGUNILzVGWb8PLXcM/
	Ru5FKM3wNatsFeFJSSL4EGHQr7IsEzWkbvB/xOrgqbm7rhsoFlJqt2DiVYThMAyO
	gakYuw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1drt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso415382a91.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259102; x=1797863902; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yn5/M3uUzsRo3E0M+nwiTD6b30BjenHOYvd0cq2I53w=;
        b=NDuE8x4B/HStuK7b21+uIQNKzLpocWWxjh0TR4rkVOwWaQu1FLB4PTbNynt0dcZqyi
         XLdE0x9EWtu7tHOrxpNgClWtgmxJqvTLDh+ASXYP0dYMTHgN+Zt0RcLdnIZ75HQJ2+qV
         G/fL0Y2MsduJhPSU11SPAX2/+JeYnIolkmqRsY6AUG/QQxt8WLW2Je8uYa/XkETfI/W9
         cUn9mU2gHHBBGQQG6bj0tYGb0NNib5P8CMMuL+PY/sH2VSYNph9gjt8yd9YKKKNfGGwn
         Am2XFVIXffNGxCy1oe2vTZCCLxhAzJ8Aw/WljJQtDrL04ZAHNiH7EdaA/TJ/3r7Sr+E/
         7CnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259102; x=1797863902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yn5/M3uUzsRo3E0M+nwiTD6b30BjenHOYvd0cq2I53w=;
        b=kQnZfNQssRJLav5gg4lVXmbNkj2wMH4pOR2/BM2o9twOeU4BID5ASSpzoHLIKRKmZq
         99emJ1SAU0aTabzBIdlu7+h5tQ4pc0CAR1TdXxXOJSWFf6JadxG2mLDJBQJkgWDSlfTx
         2OLcGzI4GfeSQ/84jFaJcUBPUBZTSW/fmPbBScSlYRBFZnfZK4+wRiabllnoZshdsyZE
         NFt2tM0L4AyMOLl1SUny3NHc1009QJSwhmqDijXzB3z3r98tI5IiEziAktC0x70cGVlI
         9774zB9BI0Arjp0+dGTmxDP7AO4li2hz/wOw7WDvknThEbQHZY+fXvgX0ZKXaSqLX5XJ
         TFvg==
X-Forwarded-Encrypted: i=1; AL+hErHfcJdLAqSt048SAw2RP9Fk3JLlUB+AdwXpjpq0/r3JohZFWu1kv2uCBqN97ROAYNRVweOe+reiKdTf@vger.kernel.org
X-Gm-Message-State: AB4q+uEyGjFRwSYIp0NiS/qsHwlszMRNX8d34CRHAMKX8vpr2sbbYYqe
	qgEu407Ujq/uNsggQ4IQQtacBBZ6TSMm9xMIaUxabTuwUjez20MzDBeWl+HIGxtW2AHnJvOdu7Q
	Qh39pCamTmHwm5dwD7KXfC52MDTMqhRCe/lgXdj9oREGfpxT+iTFcazVPmBgBWw/4
X-Gm-Gg: AZFdTZcmAPe+RfuBeqF8PuwPbXTXo6EGz2ZxGUGKmPPdUyqzr3aYOjVrpoHXFbgXkKB
	RfQ5aF7Ye300BARwyJW2Pj5DTHX+ivWhtQIuOM6P2YNMXaJnjEVF/frnbdO9CjbMVw3qAgpx1Tq
	bsz7qnjjQanbnBRXMjm2mvCxKf1kyIx0bSnmQYz7UZo0xiRzD4V5bYgQx8cyvgFD5JilqGqzjPk
	7mf9ndQjR9arG3+6Z6pvJzk+ihwlGBFkQnpR2RF59IYZ4Y8iNXxCcnScdoewXZxI9oq6Pm5uWST
	zLtBLLhsYWpVVySCaHsb8xMDn2RAuD2zWKCTRnDK6BWvyILD8ckvcGkQA/6lX4H2KC1Bepk3MbZ
	083+KefcQbwt41ZEWcq4n3LXF0vCAHMb4RJacnxXCnXVfLvGxLhsec5azWF0Q6WPsgtZx2qud
X-Received: by 2002:a17:90b:3fcc:b0:3b4:7cf:5e5b with SMTP id 98e67ed59e1d1-3b8e0680c5cmr5346138a91.31.1797259102065;
        Mon, 14 Dec 2026 06:38:22 -0800 (PST)
X-Received: by 2002:a17:90b:3fcc:b0:3b4:7cf:5e5b with SMTP id 98e67ed59e1d1-3b8e0680c5cmr5346098a91.31.1797259101514;
        Mon, 14 Dec 2026 06:38:21 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm199630a91.11.2026.12.14.06.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:38:21 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:07:23 +0530
Subject: [PATCH 3/3] arm64: dts: qcom: mahua: Extend GPU SKUs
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
Message-Id: <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259075; l=4381;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=9XS5YKAaUVWDYMxQa7IAZkOLNV1QLhb1hfFNt9XsSTo=;
 b=VwfzDzr3i4Cx1oC+gow43tDh1xufnl1bqPIB0It+4pz+E6cwHcujumAmAKb/fQJ1bKtx/cN6o
 eN6aDfkJDcFB/B9DUxLbvKD5j7pgeFdRQ7kVUKjyhEEj5HFPv0RGnx9
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: JzGQUxSZYMWAvzGX7XfYN8SDOfTBZ_PL
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fff5e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=bGiV2Qji107hfS1AHBYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: JzGQUxSZYMWAvzGX7XfYN8SDOfTBZ_PL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX/+EyHGJl++9Q
 G2YYu4y/uuDDm/IvgUZ3fcva7jG+5s8Jna7i3dyH/eHABlCuhdbYsDs0ogsNqQzsY71QENZgBVC
 Y377TIoWEcUP6QZx4LEOKoBzFxT3ofsVu80gkvdMJ25XM7URm3trjkCdN62O346QRQZOXia6RG+
 n4b4l8tyLTlYoI5b6qtgV8TCzccoEwM2rr67S1FduwLgCvIQ90UBFjIzGuVFDKE41xmkOBnTa1C
 oEpuYEZrHQu9C6nf8/SO1jd6W5Yc8TQNOsFlIysmK9JHFuWuvbuTye//kDvPfj7hJX4Kch/iVKr
 yv3JTTv3uzt82ihxQQSKKRcHEjMzqSq4Q5gtUP883lm/OwrmZvNcHGgboYLfDrgVp62lcb8v0+w
 5FnvX0B8SSS+T57XqKyYPvQ5DfE+KkVSg+M6WJcoRFYtG0y/r3xICW4I+RwDLs+pHTu2JIINghq
 VrtGhUwZv60z2bEQYaA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX9PQ7YaZQ5F+7
 AcIL90hay7PCVM64SvMsXAaCQkteVGtJ1+idyCtABttusjZeirF+DI7sWwp3IRRdfuXfydSbIHp
 Ywb6ciRCL7GuqR1teKiabhzBrlcPOFc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

Extend GPU OPP table of Mahua with additional SKUs to support Kalambo
variants.

Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 62 +++++++++++++++++++++++++++++--------
 1 file changed, 49 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index 9826ee77f12d..279919e78897 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -154,7 +154,7 @@ opp-310000000 {
 			opp-hz = /bits/ 64 <310000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS_D1>;
 			opp-peak-kBps = <2136719>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			/* ACD is disabled */
 		};
 
@@ -162,7 +162,7 @@ opp-410000000 {
 			opp-hz = /bits/ 64 <410000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS>;
 			opp-peak-kBps = <5285156>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			/* ACD is disabled */
 		};
 
@@ -170,7 +170,7 @@ opp-572000000 {
 			opp-hz = /bits/ 64 <572000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
 			opp-peak-kBps = <6074219>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			qcom,opp-acd-level = <0xe02d5ffd>;
 		};
 
@@ -178,7 +178,7 @@ opp-760000000 {
 			opp-hz = /bits/ 64 <760000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L1>;
 			opp-peak-kBps = <8171875>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			qcom,opp-acd-level = <0xc0285ffd>;
 		};
 
@@ -186,31 +186,67 @@ opp-820000000 {
 			opp-hz = /bits/ 64 <820000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L2>;
 			opp-peak-kBps = <8171875>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			qcom,opp-acd-level = <0xa82e5ffd>;
 		};
 
-		opp-915000000 {
+		opp-915000000-0 {
 			opp-hz = /bits/ 64 <915000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
 			opp-peak-kBps = <12449219>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0xff>;
 			qcom,opp-acd-level = <0x882c5ffd>;
 		};
 
-		opp-1070000000 {
+		/* Only applicable for SKUs which has 915MHz as Fmax */
+		opp-915000000-1 {
+			opp-hz = /bits/ 64 <915000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x100>;
+			qcom,opp-acd-level = <0x882c5ffd>;
+		};
+
+		/* Only applicable for SKUs which has 960MHz as Fmax */
+		opp-960000000 {
+			opp-hz = /bits/ 64 <960000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x80>;
+			qcom,opp-acd-level = <0xa82a5ffd>;
+		};
+
+		opp-1070000000-0 {
 			opp-hz = /bits/ 64 <1070000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
 			opp-peak-kBps = <12449219>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x3f>;
 			qcom,opp-acd-level = <0xa82a5ffd>;
 		};
 
-		opp-1185000000 {
+		/* Only applicable for SKUs which has 1070MHz as Fmax */
+		opp-1070000000-1 {
+			opp-hz = /bits/ 64 <1070000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x40>;
+			qcom,opp-acd-level = <0xa82a5ffd>;
+		};
+
+		opp-1185000000-0 {
 			opp-hz = /bits/ 64 <1185000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
 			opp-peak-kBps = <14398438>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1f>;
+			qcom,opp-acd-level = <0x882a5ffd>;
+		};
+
+		/* Only applicable for SKUs which has 1185MHz as Fmax */
+		opp-1185000000-1 {
+			opp-hz = /bits/ 64 <1185000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x20>;
 			qcom,opp-acd-level = <0x882a5ffd>;
 		};
 
@@ -218,7 +254,7 @@ opp-1350000000-0 {
 			opp-hz = /bits/ 64 <1350000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L1>;
 			opp-peak-kBps = <16500000>;
-			opp-supported-hw = <0x7>;
+			opp-supported-hw = <0x17>;
 			qcom,opp-acd-level = <0x882a5ffd>;
 		};
 
@@ -235,7 +271,7 @@ opp-1550000000 {
 			opp-hz = /bits/ 64 <1550000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L3>;
 			opp-peak-kBps = <18597657>;
-			opp-supported-hw = <0x7>;
+			opp-supported-hw = <0x17>;
 			qcom,opp-acd-level = <0x88295ffd>;
 		};
 

-- 
2.55.0

