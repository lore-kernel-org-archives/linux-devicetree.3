Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360317;
	b=LnsZR9BdHyegUUeYLoK3WVCewEY+dBMR0/F6v44BPf1aFupcISXq+MQlV727YFY1j7/g
	 wJrPp+gh9lawFzn4NdbJ3ex75PdxhDVWrZU4sIswQXIpXKu6q5/oFocnMZLq2OC6Ro8jx
	 FM1h0kyur4bDbnggLbXLToxPKB0y7Pq7WISbCfkJ2IqN+kcUumL0eLUVwzeDxZs2Mi3Gb
	 xRNrGuKZ5wuT4syfBTN6bbrs/7Lhe0LYoImErE01lInu63JV/B6pYu4d4+cjOtd2xR4hn
	 n7fcZ17IIFFc1/XQKXTO71nkN99LiCuM9sFdRLvjGjcUgHOEsZE/NPGgO4sopcr3Elw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=;
	b=GCwxJLbRHSx/rzwOxsuib82B7qx7M1PjwefE7NlxWXnAsP66yUt4gOGWbl7TkpWPweAb
	 s8Manof9I7zXYqtYuDoSWN2mE/+7d/ZsIUCcDX0zOtcH2vKHVsog7iHssj1RZJQVBqpT8
	 GVGkXyYyr4DY25drPpcY+PIL5QKo6ZYKbvkHX0VZZQGf+raoAhBTdJRQggUXtYy7zpEdd
	 VaeQg2RLVeEawKoSDmCUfCgjjeHRd6ViH4nxtDBtr05sJj0i+b76shAL7a7Ndknfbz3Cr
	 3NYeahs/3+5Gqf0uduvivAci9T9McfAlkycxLl9rWTssW1yRnJpVklueQ9XV+63XsOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utj1iJO5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESlVAV0+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B6F606A320
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B6F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utj1iJO5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESlVAV0+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7v2Fv1320578
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=; b=Utj1iJO5JWqzBzdq
	1ZlgBDb9NzdQoG9EqdLzdzWFISop1uKZbbVg+fMh481ttp+DD4Z0dFFC1iU/l0Jn
	2kkEpIzqd7xvoN5AUtvj8jxuMuEeVKbdDMsSTpF94ZhTx0mxSNE/IRQZPyhe0oFW
	gaby9JNr2YRdLmB/G1wuccqdiZPwptnen71EB/WnIX8B3x9FbxB1PCCkbh2HB+y1
	ln3BZBeAkzNXIc6jI042gOGdSH1F/LPHpASnZWK4mAldx3qfX/tkVxXVXfgXaydM
	dkFfJjoOcfnNXlPtWZDBv1ClYxeyrXfI29tY0KQxyT0ABjq4oHV1g3xRK9iB5AAa
	dzyD5w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yj6t0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9531089004bso910110185a.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 00:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360315; x=1798965115; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=;
        b=ESlVAV0+U3Y0d5NNuS+KR5hRxVgiAaGoW69FzK8f1vowng1Sfnc3R4qv9sMKtSq0UV
         UpDP1d8PywqsK6spkYOFFJQrjzzzW68zmmJ73Sx6Y3iX08o7aMZgmXcrFALiShavwJgs
         NRrTSqvBtAM4oh9e7iEkvphPJ+2nQL16l11er5PiMGReI+n4tbjBIclXbsL2t0kT+WcJ
         ShGBb6k79U51zfLrg7SbE5rM58iVd3M4jEMhCp5OoSfvXotzFirj/OQLPVCd1WnpHzha
         i3GbXPSedjGsyb1fu443RFlXEBhMKBnWiNZJIpz+AeOsuCNk9uoiuv05er6SZPEl+3w/
         d1Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360315; x=1798965115;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8+ryGUIVscSdN/srwPLl865kRYYh9AqMk8ikz4eghw=;
        b=rPH6bcz19cYF5V2knIfp+cJzE2vWIgBWZV+MC7aoDeFIrsY03eSqTj5Z745H9nO4Ts
         ZCZUaSEEEOMS0k9fZFQH+1SiVj5L2Y4mPIza/hy6f9EG+WbNB3rIiLDK0wMobZmA8sTI
         IAX9a7jDT04rF4Nky+PrMZO8YstEzKZ9pFMy/MoYQ+QXYOrPLklAAEV6cWSmgLGJ1EuY
         Dn8y857oAXYGRu5n4d9HVMTCJk0C8nm0Vnkxtorm2fbvHDtdiytcFhm/EWFj1bbLMBCX
         +/PqN0BcQSxxpzd4dNHIjeEUFfK5qn36K03L/heOj7mMBuMbV8cKjQUSpwZUJk1Zx/se
         5ZMw==
X-Forwarded-Encrypted: i=1; AL+hErH4h9d+r0EO9ETeJBGDKhVCQbJ/DNtlgYBw07tSl0G/7osJ2Ha1vJwae0HWYcylucYm4dkoG12C2Kbn@vger.kernel.org
X-Gm-Message-State: AB4q+uHOqaIoN//FthO+l55VHbPuTCgx9Ntetey3unPvy+AvL9z4xTMK
	FuVqc4e77a6rU23FqTOV72ant/4zHctNpERm55QFpkLw5Lk9vPdcqzSNt37evgMFxEq69GjtZY7
	Cb1qFkG/JtIZB/ecMWAXIGhfVLRWD0jOLBIV0/s45qoru0IUDnGToVERzU6StVlLy
X-Gm-Gg: AZFdTZcFEaJ/x4JN275BBdnwb6r0eE9Wj/4hkWd3NMIqFC04j4smyvTQRPiBPrFhfo8
	L/lYGoxdj6D7tyRLWH2Qhxi2BowNvXFC1rkL87tnhcgD8wuDf9ljJjCZxc+4BW8S6xn+Eu+JBNt
	aZ0fkGvIgAxcR+gMh1F+bSQB/xWZtkJQAE0oZTevKg/e45agOTv0I0OJt8B7mv8rpjASJyKQZ+D
	8KX8hgnXpSZYZkowD0wdLFLcNBtb0MCTzgT76mtj+bw5seALzuycj6BjbdXiMIgWkrgmfH1fim7
	8+R5XbwUoAm+gkmyJ1wQVaMEOV5QLnmwOMKqQvmxScjn8ORbdG7Gyxc/ORK3s+Mjy6Qlyxg78jX
	cC+f1rhXP2RUyKruJjvCQyGCHdnGr9k/s2f4DmfulvpvDPrDJ/QlXFHVAfr9NC48XMG3T8Zq/Vn
	AU5JicmDLokxd85bvVka1qC+hh0Bms4b8iDmKMyJXfIVvpqcgiVZ+vf51s3Cd8yhhpe5YFfFGQ
X-Received: by 2002:a05:620a:c41:b0:949:b99e:1d6f with SMTP id af79cd13be357-9559b2d28a7mr3014918985a.0.1798360315075;
        Sun, 27 Dec 2026 00:31:55 -0800 (PST)
X-Received: by 2002:a05:620a:c41:b0:949:b99e:1d6f with SMTP id af79cd13be357-9559b2d28a7mr3014915985a.0.1798360314586;
        Sun, 27 Dec 2026 00:31:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:22 +0200
Subject: [PATCH v3 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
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
Message-Id: <20261227-sdm845-slpi-v3-4-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3026;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dz/EVjN0UIQNbHu6kbJ3GeWtMRWd7yXjT3ytbPMwE+s=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzfYMER639FU5jpdJOmSMrquzcC2NvJfnsOz
 9otMXESVeOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3wAKCRCLPIo+Aiko
 1Wn+CACuUcbpKJA1SIOzfg6JOkw/0NQJz+JjaPlZOnZtkAhvxAKf2930idorpbXhqUjkqwt97aT
 lJpxQeSGmfbEFPttQig7/rb5ztS37z9Ktredie4itTI7C7nLczkC9PJPtgalxLZn7lguwC5OCId
 2LPNgkhEmv21H/sO61IJN1bKH4af/R1qtHZ8LKynmg3Id9l76ESYy9f+LofopuUS4Lek/etxRSh
 2gab3L+xXtHUSE3iIX3/DGQwmYA5CWtNgPh+51GCOlS3ThKPRwld79KQ2jNea01TRPr09mLgBBx
 h6BCeGygJ/Ouz/9EmxPOiAxpZ1J6Nf4KQBfbaK4dU68wpOud
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfXyi74sF9UhP/3
 lCXGkCAWbTxLxO6MeDbJTqxwMecGxrXdsG7gq/vjpfzZRcqGCcwcLjEPYVcchOpPCPNtKZyZlWJ
 DBnmZshudgnFh8JU6xPlRy1DB9RU0S8=
X-Proofpoint-ORIG-GUID: EL7W1Cpn9_UokhBGwj20zaaDbJQVsbrg
X-Proofpoint-GUID: EL7W1Cpn9_UokhBGwj20zaaDbJQVsbrg
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b30ccfb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=sO6z74UmM8PaZcTTbYUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX4gdrDiIhFMge
 uaLvHG4sQweYhyTD9l1zhUUrGR6rbdXV1HgxOWowKYCrVvASgfriJZSgMNmJSnY2YaiU5fMYkJI
 NA2dOzUbqlW+EXAR6XMXBFLwzf2IlFtyCANhDOEECh91M+YFkQrTit7P8vgoOsg8O4xWCwfANhu
 ObGaePYLqRNxaJZSC+Ckau8CNX9er8Ww3YG4TA+t2r0P4c2U1vMPwqoHRg0wtpqsB7WJGl8PZyT
 2G1dX8qMfoMm3Lry/VEEsdhMywQpKmQMdzu+WMkh5byrapAwTpHc2PXLTJZPiJgzoC/RoHHsmof
 w6hwpHN78TTAplMzv4LmKTeXZeHFUwseZV3O2R2IALWHy5wd6fg9jNxcnghmNs0LHP1U4Ayvo7a
 CcZbM6REsylS2S0yutu9JhLm8EfDqAVlg1ecS7b8a2WTxqn7GqJg6VaDhAfaYODreRqYO/vDM5M
 014IBSmtfjUZpUbT8QA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
which runs the sensors stack. Add its remoteproc node together with the
GLINK edge and fastrpc compute banks on streams 0x5a1-0x5a3, using the
SMP2P edge already present.

The address and the coherent compute banks follow the downstream
SC8180X and SM8150 DTs, which place the SLPI at 0x5c00000 and mark its
fastrpc sessions dma-coherent. qcom,non-secure-domain matches the other
SLPI fastrpc nodes: without it the driver only registers the secure
device, which the sensors daemon doesn't use.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 68 +++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a7485b62fe3d..536309f11fbb 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2525,6 +2525,74 @@ glink-edge {
 			};
 		};
 
+		remoteproc_slpi: remoteproc@5c00000 {
+			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
+			reg = <0x0 0x05c00000 0x0 0x4040>;
+
+			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC8180X_LCX>,
+					<&rpmhpd SC8180X_LMX>;
+			power-domain-names = "lcx",
+					     "lmx";
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&slpi_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 170 IRQ_TYPE_EDGE_RISING>;
+				label = "dsps";
+				qcom,remote-pid = <3>;
+				mboxes = <&apss_shared 24>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "sdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x5a1 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x5a2 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x5a3 0x0>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
 		remoteproc_cdsp: remoteproc@8300000 {
 			compatible = "qcom,sc8180x-cdsp-pas";
 			reg = <0x0 0x08300000 0x0 0x4040>;

-- 
2.47.3

