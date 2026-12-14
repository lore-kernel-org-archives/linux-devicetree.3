Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259097;
	b=m9oNXrukR5mjPduwhlxGWnOylrB7KdnJBlnX+vPsANZTKwN+lesRXZiVgdbDEf8wUF6s
	 9tFOXVRAKZ0JjRbJ1v+M0C2Uqny/PzmWiY+g4mtJCkI6N01qsr/n4PKLuX43m74BfeHLJ
	 VrvRTDGH0dL1M5F5KsOGV7iFzRwZEKYaWWd2C4Lq2/bvVReYHYoY8BceZar2NULVNeUsm
	 /bPCMR8JACELYQZa0QZumn8Atp83B/jJrR37ApLfP3o+f6O8Njlvgm40XJ+VWQUuBM/+A
	 WMGi8nJsSNF7iUYtUQwI9ajozJFdc4fEZqdNr/jUI9LvBtKXboCfYHX+vZ9rSrqcgfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MuvyxdsgQlpCBvou7kNFI//TqIXFIJTVQuAFgfNkpkE=;
	b=EBqq/TrlFJpmGXM40iW6tR+pqtbw+/JrqXzPudDXEIA7VvUhWumk/DueC+UQZL71bmiD
	 s338xtZaAJFPVx2y5LKKUubVMoohUkCcym20g/os6MM4Tf2DvQSUfajb4VY2orDkuryAX
	 G2lWej6KYgYcJM4rBsGcERQNiW1tTyy+Kq2x72nRMK5Gqp0itOkTc5ucts3QdaeJwr1uu
	 DX9tcv5M4xadCDXZwsNrIhrtq1EjvlTH+OHMYEHioZbfDxCtZomZLa9S223HnBNJmonGZ
	 Cnks9mq2Q9wstSbxFiv7H/99QDi4TCGU3ruCcLWNd0ymJ8SGZWyyVzKlH52sxcK47+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3l2Hwse;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6bMAORx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27943606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27943606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3l2Hwse;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6bMAORx
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvNc3637151
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MuvyxdsgQlpCBvou7kNFI//TqIXFIJTVQuAFgfNkpkE=; b=Y3l2HwseEsT9gNcO
	uMK9LeGGIP8NVM+NtJXkhbTfcaWkdjhoIeZZ+v8VDgS1Cyqe4WiEuDNWVYBvvG4G
	EGHVtKSEnl0ZJlkfWD5kbnGQN42zuPtlL+wJMedo4lbYmJuL4kUaZVr/H5gVdLE7
	3wMfu4CcuRQF5Ug2/bEd5VRblJ1kpCc6gAsioe9amUbn/fQ4RyUKLrh48gMeyYHG
	tABsr69LwmZ+YUxT493lFUf9nlaWldL+YD4PZVxU632YhwZzSmXMv80XAVl5FmWX
	RZUCr0t4XcPYN5Ax1hYGdossjq6+1czVlxOye/eZrbnzermUYqRhUonuoHsxXEk3
	GWoMWA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd997x9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:16 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so4550480a91.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259096; x=1797863896; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MuvyxdsgQlpCBvou7kNFI//TqIXFIJTVQuAFgfNkpkE=;
        b=c6bMAORxrxwp2BTUcvacWcvYVeJD2cG9b8ulmU2xqZDBy+aTd0cFh3KvWc5qOwkm/E
         lq4ItsjCC+8L2zAPnUgTwIMHJvI9p7BP7aqWbQUEpca1hc4sa77qBqpOtn2RO4DKCpBd
         17xlJvtEW2VD68Ma4XQpkDwpdc8qlbeDYguy6bRFzNRBv4H7OhTpH7o9/qQYZRQO73qC
         mbeuja0I24rgqvy3TDcb0tv1i+VA3a6H0DoFoPNwfYUe/2gyX1ynAAMaR5uWV4MO/z4U
         SEDu2xnv00WeTRnoNCV2jI6fhc6AHvpn77GweBoitDzNp/nUE9vXj9baUjm6ACAlKw10
         vvXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259096; x=1797863896;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MuvyxdsgQlpCBvou7kNFI//TqIXFIJTVQuAFgfNkpkE=;
        b=0igkMIyZ+8ERJDnSKC/z2HYxA65GseQHeinBBMrj8Q+P9YIedJ/QV4FkG3i/SyWrkN
         0CCFHuZSar61EGEIh8wE+Cspi9EM5FSdZlrk4yhYKsQDCSjhbSJs5DMV0okyTo7A170q
         PP5aZjGgO0jkl4pbadlZNQOZqVeEZi0i6h22nHfC6Qb24xPLPgLejz30PenyT0XqXO/Q
         nycDMlUXD0dWnf2XaPK4/dpioYRBLh7hXDzkPFoONuQJKBKOc6eyIlBs1XNWTUyybE2F
         kIsUFx16uWzjhR04fX3N5Gl05GBC0PNle2YyqjA2En2rOC9K194FeKwdJx6zcmeppY0R
         ReHQ==
X-Forwarded-Encrypted: i=1; AL+hErFmSZN4YHDj5ZIawg1ohMKjGdxZ38XtK7KZOGxzYvrKNSD8aM4Q07ny90AbQ2nKmvVjg5HPyDWr8UTk@vger.kernel.org
X-Gm-Message-State: AB4q+uGVMp71z1/bwER5Yf0A8zaQW1+r6vYrH+xcAQIVqwEFPV2dxmgw
	TnKrxKBW4sRV6uRBPRlTBiop+Owci6A4j8yCUPPRj+qI88vv0yTbvhNWcsnSNOx0EC0Eu35EQSG
	PuaNFik4p9nXPzd0APXNLylhYgs1QIjppNEz9TcyyCOMADoYtl8Iwdat22PrksYN+
X-Gm-Gg: AZFdTZeuVUeMMtWgKYG41N9Wwne++HQIwZnAr/pPsTe+p5C+K32bjjh/w5l+EGlZ3vs
	HUxLhHahM9+sFjKh+0+mAgb3bXdKOWZ99lGzXBNWROe+87LwrXbmP7EXxwkV5rAWo+4XD2EmBGE
	nCJYy7VkU07s8/nVmK7nIayORoGLn4fKY1JH/WLUURg5yijec0NOSTW2kQdvkee6UMA0vVuX46a
	3f+B0Sg0L1rOam0r8vIJQPKf+3fhrk/yfEhzuIfiVb4mMxe+ZmUfofltFQKBv3FHDJo746JPGXU
	9AUDU+1DLY305nabwFGrDruCOar95PcM7wk+VqcHjxJZ7Gwcq6FPUYRNK5JIIHXS3GgZTrcxvXQ
	C1m2d8jct8a+pvejCP/9Irg2YWxXr8mmhkA8VskBJck4PZvAeBYTdbUm9Eskdo93ZTx7pKx69
X-Received: by 2002:a17:90a:dfcd:b0:3b8:ba8a:f10b with SMTP id 98e67ed59e1d1-3b8e9d2f593mr5162025a91.1.1797259095522;
        Mon, 14 Dec 2026 06:38:15 -0800 (PST)
X-Received: by 2002:a17:90a:dfcd:b0:3b8:ba8a:f10b with SMTP id 98e67ed59e1d1-3b8e9d2f593mr5161980a91.1.1797259095041;
        Mon, 14 Dec 2026 06:38:15 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm199630a91.11.2026.12.14.06.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:38:14 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:07:22 +0530
Subject: [PATCH 2/3] arm64: dts: qcom: mahua: Fix GPU OPP table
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
Message-Id: <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259075; l=3997;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=vK9vg1J+SECz7yXEE51DeJnQl9rDPWqMjKEAXyV9iRM=;
 b=tJZW5/jZeetqsZhaYDjo9af07yp9zBw7c1xMG1w0FQC5Im6RgdQgcpCKlOt19RWX4vuModjGx
 5WzP3gXuRcjAjP+xPnPu/hIghlUjbMASm33j/xCakwNFe4SnZXcGM+W
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fff58 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=YhrUOGPP-lRDC99P2LUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: pouwvQxj4aTYrpxhqwAnf9f0Wpzgkwkl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX7ND+M5uKy+YE
 EHx7HVs1JF8Chd6OqswnZm1Oi/IRD0nPptLlh2J7fuABEIRMxMEWeiB6esnhJqlnH7l/pTwOdR8
 L1gnHCTMcNvHKx1RiuUBdQXGyDEIPg6/OL6ykGqgHSwb+26WAPg6yC6exC0IMKYg3nteuTHZT+T
 vHQnDNhwJwolkhn0qubmU6Ntv7xGny0bWKepIYHP5hYvV1nDCvFelSdMYpFzeSXTlOI+fLERiuT
 GJP45P1N0SNLZaODOKgAlUDBH2kn0hd/fSyT/o3calE05VL6i8hmNdWj1HHCy0l5tMXBeW7NIQ2
 gMC8/BrxqcIEI6T/mx/jnFT95Sw7VbZJhb1I8xv1lJa1Ofqcke1s35tCKV0xrnc3l7kMCABp+zK
 j/Bl7JwsAdBlU89lzSXeH+f4nAIwTplyPgi0LwOXLRMJhl6KZodsLK0G9OARekkoOUoPIWpZs01
 Xefj5NF545J7ejdbOhw==
X-Proofpoint-ORIG-GUID: pouwvQxj4aTYrpxhqwAnf9f0Wpzgkwkl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXwYtCtEHS3VUI
 wmGYxtj5mrNHCtg/9ohuA5seDozKTUWGhcw6Fh9wWoU9qxGxXOSNSQFDMKfYro5JYgatstfexT4
 8JMqyTj4Yj4beEwusILmSJqPUssk4VM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058

Mahua inherits the Glymur GPU OPP table, but its bandwidth and ACD
settings differ. Replace the inherited table with a Mahua GPU OPP
table to fix both.

Fixes: dbd5d59091f2 ("arm64: dts: qcom: mahua: Support GPU and GMU")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 111 ++++++++++++++++++++++++++++++++++++
 1 file changed, 111 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d..9826ee77f12d 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -25,6 +25,7 @@
 /delete-node/ &cpu_pd16;
 /delete-node/ &cpu_pd17;
 /delete-node/ &cti_wpss;
+/delete-node/ &gpu_opp_table;
 /delete-node/ &pcie3_phy;
 /delete-node/ &pcie3a;
 /delete-node/ &thermal_aoss_6;
@@ -144,6 +145,116 @@ &gmu {
 
 &gpu {
 	compatible = "qcom,adreno-44060000", "qcom,adreno";
+
+	gpu_opp_table: opp-table {
+		compatible = "operating-points-v2-adreno",
+			     "operating-points-v2";
+
+		opp-310000000 {
+			opp-hz = /bits/ 64 <310000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS_D1>;
+			opp-peak-kBps = <2136719>;
+			opp-supported-hw = <0xf>;
+			/* ACD is disabled */
+		};
+
+		opp-410000000 {
+			opp-hz = /bits/ 64 <410000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS>;
+			opp-peak-kBps = <5285156>;
+			opp-supported-hw = <0xf>;
+			/* ACD is disabled */
+		};
+
+		opp-572000000 {
+			opp-hz = /bits/ 64 <572000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
+			opp-peak-kBps = <6074219>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0xe02d5ffd>;
+		};
+
+		opp-760000000 {
+			opp-hz = /bits/ 64 <760000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L1>;
+			opp-peak-kBps = <8171875>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0xc0285ffd>;
+		};
+
+		opp-820000000 {
+			opp-hz = /bits/ 64 <820000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L2>;
+			opp-peak-kBps = <8171875>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0xa82e5ffd>;
+		};
+
+		opp-915000000 {
+			opp-hz = /bits/ 64 <915000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
+			opp-peak-kBps = <12449219>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0x882c5ffd>;
+		};
+
+		opp-1070000000 {
+			opp-hz = /bits/ 64 <1070000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
+			opp-peak-kBps = <12449219>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0xa82a5ffd>;
+		};
+
+		opp-1185000000 {
+			opp-hz = /bits/ 64 <1185000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
+			opp-peak-kBps = <14398438>;
+			opp-supported-hw = <0xf>;
+			qcom,opp-acd-level = <0x882a5ffd>;
+		};
+
+		opp-1350000000-0 {
+			opp-hz = /bits/ 64 <1350000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L1>;
+			opp-peak-kBps = <16500000>;
+			opp-supported-hw = <0x7>;
+			qcom,opp-acd-level = <0x882a5ffd>;
+		};
+
+		/* Only applicable for SKUs which has 1350MHz as Fmax */
+		opp-1350000000-1 {
+			opp-hz = /bits/ 64 <1350000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L1>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x8>;
+			qcom,opp-acd-level = <0x882a5ffd>;
+		};
+
+		opp-1550000000 {
+			opp-hz = /bits/ 64 <1550000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L3>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x7>;
+			qcom,opp-acd-level = <0x88295ffd>;
+		};
+
+		opp-1700000000 {
+			opp-hz = /bits/ 64 <1700000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L4>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x7>;
+			qcom,opp-acd-level = <0xa8285ffd>;
+		};
+
+		opp-1850000000 {
+			opp-hz = /bits/ 64 <1850000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L5>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x3>;
+			qcom,opp-acd-level = <0x88285ffd>;
+		};
+	};
 };
 
 &hsc_noc {

-- 
2.55.0

