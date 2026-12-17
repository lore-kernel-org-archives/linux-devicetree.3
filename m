Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502162;
	b=sKL4qxpKipY5OAVvf6XqxeuuT/yj0BFaCIAfUJpdV+X4395XfIIIoIORIgw/j117rd6X
	 JdEK3v7hK7elbGL09usCYBgirFRVNOVkrbN9LT9LcX6cLcj2TtcJP5eJhQSEJIlyITYzt
	 hgJIglcYGhE8Kwm7JZgaoD70Xoo7RF01zl2ewsfEqL0nv3xIYlA3sau2OU3iOQpFswDCx
	 L6lb2e2RoB/8DwWFPg0KqCNgih1pemmaNszjK5jaC+aQ1xDdjbxhR13RBgMhqbp8HqzfC
	 uez4rDGDRn9+pqIbGrJUrOLU5zq8V2ss1FJiC6rtD7jqk0w79J5QTjt+jR0l6f/+rMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
	b=j2avlkQJDqfDEOtOAuU7XMIl6ZneEwd7xiUzY6EOgkIO43x7AbggQicODCGr1sB9fdmv
	 2e/37CjSxmwQ1I87ZbyfMi2owTReUt56bMqwhpJXxI9PqjmsOIjianmCXyBYrK1MJiNSk
	 G2F3N2+dheClG6VDfbapi5frTyb8aOvapu7NHwuINZlCWecjVYtDoIm7+Uv2YzYkoVmWU
	 OizLooSkVbjCdajd/f3vylHFDGzxC1/SSCRCMVjYWeiTdIypjNz8gBCR/o0hedMwYsY2P
	 X3ZmOgOQeh/ny/HyeZnyUmndDAjDQQvzvZIQmlUYC3maWCWQWxBHBblpMzDcmaYA1Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuxaqA1A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eF+EbDsA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764CE606A695
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 764CE606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuxaqA1A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eF+EbDsA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c7sc2395648
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=; b=UuxaqA1AvvtNsJ/0
	93A0UTKAlvc2iimyY+iztnNzMqTIddVkzZcUhf9s7teOm1KD8HD/p+YQS7Q7Djqt
	8hgtxVNvNv6cp6zNTaFQssrhYAfFnYkIU71IArMW1VY3TNsK0NFrRYYiWa64PR9s
	Na/9lee1mwZqbXnKZEZ5MRpNraQSjjpuTWp7Zu0m7pA1whqDhHEYxtDI98kHSQ++
	3bYQUS4HYevya2AHrmA1ERGK3ENMIY0zYolOPUfIFWcu/pV30dOHQbz2MOoBul6y
	jFwXYw0NgOASvlmDgzW1eSfkTjkXGK95tfIf8C/bbV8N1kwBVRsO51nNHCJbhYP/
	X86+rw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkrbq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:09:21 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so129111885a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502161; x=1798106961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=eF+EbDsA/14xrZhUL6t4UM3zoNwOM69K0iiSr2KZqk0Cv8MpLBNx+2G+iHFelEyzzP
         YfO3zzk+z1ktyvOobaoq14liUxAXhVZlOEGJZ+hFIr+BUTiJRkoVM47F7LFIsRNasuXS
         Jve/dMx0G34wRLeUCHEgE79sBnbbvyqo7uFif3tUjLta98E9Rzd0EuGxxqN6QSUoyRUe
         Gm/t70+eZBx3aX3haIQYm+iwBnxjdRbFK+seoR8e1QsEY19NJcTEixvFu8NQBChtPcRg
         XE1tXYWFkjX30PYkWERKiczd7DsH57B5kKrFrQvqttbagV70WPba3sx78jTwgiGnr9fb
         XHvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502161; x=1798106961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=hu7VsgJ1BS29k9hiuw4KEpFxy1+DdO5GkIGLG3MoydNukMNiAxsgCAdy+vXyFfS//w
         xC/oLaeruNSFdH2aqSC6OPxPU90wuSb/0CM2b2JQYjMx2sxynOyBOky37Q8wIBy3vOS4
         W2kNWm+E1T+GIa5XZmMOKUNS9B9zsFy7N3V6cjcLWOeIPWXPH83S1eWUdUCCJ4OzDXxS
         t6C4xMnsioaZpiS+AENd5UZon6Z3bDp7gbzL2u2IUcMswQAzN+DavB8qRbIZcNrFTYm4
         vZ7kbUqyD/wnt+4UcC+bdcRiQbvEOPlasam/a72o/Knt3+Nc5uSER+4AUJj/iLTyNGQa
         2Dqw==
X-Forwarded-Encrypted: i=1; AL+hErHyz0OhowcgwU+NpIbqLM5FcW3PKCOEl92tJqEx56J4j7zaQIpbTu5mm44AQGW/roxSwxZKIiOLy6cs@vger.kernel.org
X-Gm-Message-State: AB4q+uGHuy9S0YNcNS/rJ2KOoEv/DPPwn4ssL50+bTpfZzCkVCNGsaps
	hrbkT4C7avpy57p7pgh+5pwirojVwODKAPC3aiBui559Vr3YEpWxN6mGBuqDrUFfMrrXTLqdDbv
	/4kLyEztv/06R9rLIqOGdqut65B7VRP+mBIg+PPCjkmkRQKVP94r4krsYAsIDsBLY
X-Gm-Gg: AZFdTZf/kJPSzekE3ZEfBHdlPJEBKoFRvvslYl9c4QpcXBWMHNb/d5gS9Juv3jSgmPS
	vhD8p6zyBkMQ/PczO5LQOrUcNpqkrl9z94qfdcOwVcuVYj7tWcIsRvR4Tk2GjfBKmgldWia8a2Y
	D6QUKSxl4MflQBMfELvE/0vxuC+uHIxKSucl5RMF9HIaxy/wXNMSgQOL2uT9zzKlNNeoWD6neQ+
	TMQUsH1c0BOwGE+/vX80lnNZMPy6s1c+RrsSm5q0UT45qoFZWAS6So6qT81uOPeZMLek8zk3V6F
	SjYIXsE1mcuhHG+/vMl3WbDxtQ/tjrmOEfwwtWBAEQlRRYgZMU4i0ktM9fj1xcMLGzWKc52/+A9
	CmfXnPy8cbqpQbtx3/3DIDenAZUtup2B1ZwWGvO8Dy5sTDbI8BSyesyL4NGoCfMHeQW/qn/eMuo
	lUyVNSyJ+7i6HME4MFiXxbV5VcXIiGbabyBS66IiPK31adxqla6Gq8Rh9aL6OdeSbU2tV7Perb
X-Received: by 2002:a05:620a:2616:b0:94c:8bb7:dfe2 with SMTP id af79cd13be357-94f11c0dda9mr198089885a.47.1797502160941;
        Thu, 17 Dec 2026 02:09:20 -0800 (PST)
X-Received: by 2002:a05:620a:2616:b0:94c:8bb7:dfe2 with SMTP id af79cd13be357-94f11c0dda9mr198087285a.47.1797502160497;
        Thu, 17 Dec 2026 02:09:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:01 +0200
Subject: [PATCH v3 5/7] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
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
Message-Id: <20261217-sm8150-display-card-v3-5-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1089;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ECTUFgtUqudJY5qusYbII7NG0G1SrokUzlAf+SstO7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TCz/fth8FM8HpCnemzqgDDGw6QN5HX3t2u2
 9c4WXI0kr2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wgAKCRCLPIo+Aiko
 1anXCACDXiXdgjItiktOXGEppxAlnoVCgPxeMRs//mUttrF7b4UX1l9zuOXFbWnv/FKeDe/ZDf2
 2iQ/P0plu3V6jBDD4pCyLr071Hchf51vsJVW8QbvcHJCYjjuRfuX9AFkrCT5cwk32GUYXuYvKq9
 vbwqgE5zBES/PFL7IuMVV3v1nvhfSk2KX5AKQFZHCMfHVZr3V9bRbbjW6I3vEYiG5O4VzSZDrsL
 bZN55V8a2G8Pyiz9RYVriajcCqh1mzzoYd6+VdiK77vNvjOumXg2i3s+CerIbivzQqKGpKIbR4G
 5EAFSMDa0E33zy2gCmFDQc2BgEUVimTFwvZWKHovj+mlBTfK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: mP6TDKCdja3Ik44A4zgSiFyRTQtBuJmA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX5TqQckVxagbY
 U8ccaUMm2VztrLUTtGdzAg4j543a7sADnj5+HO5M7nPn60yKjsM1v869pa94tKUvu0bkeMToKnz
 TVAo2MbGHbSsHpBYCN/Dk6xJ2vF/5+Y=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23b4d1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=a8YgrFIUZnlsYaPg6kkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXx40hgiIJPN0Z
 GRe8oKaH9SvFM2HYcsqtFmyo6xwu4IFIYumT58PB8OEEfclcCdNAPhHCOlB641uiOLks9PAdcnt
 nj9vgxlL3c4jnYBednYVgnwR0H6n8BV8W9d6fhNNkisePwBwhZ43zZv75r/gtzy9CS3PswvgHfu
 EIyPC4UHy+WfT67ec9VYWSbDIA3eqdQ2EFeRvV4tLAgmxmyMdJY1RoPn/j3u0jy4L9gZ+Ag9Cxb
 MbYd+LgS4Dq/FsM3ZOd9WN1qa1X9I5RK89jB9uDbZYmTjM71JjfDwq4fzsqiUIENDhUQ7ue0gsD
 P5deApfaHLQko2T1IKB6+Lifk+XyglXxCH4a65X+Pohppj9qDwT4YmLbNfAqU6hEc1w9b9R4Zih
 xrVnAz1/nbqFYeNECAyU3nPee1hOg39pnu9Pi7vWFclqW6Gb5n4Oe2jr4arJ0abyoqw6lPJ0NV0
 7uhrycEXJmufyCI7KQg==
X-Proofpoint-ORIG-GUID: mP6TDKCdja3Ik44A4zgSiFyRTQtBuJmA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
the wrong address the mux driver fails to probe, the Type-C controller
and the DisplayPort controller keep waiting for it and the display
subsystem never binds.

Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
index cdced5c848d3..8f4ea981bb89 100644
--- a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
@@ -434,9 +434,9 @@ &i2c4 {
 
 	status = "okay";
 
-	typec-mux@42 {
+	typec-mux@43 {
 		compatible = "fcs,fsa4480";
-		reg = <0x42>;
+		reg = <0x43>;
 
 		interrupts-extended = <&tlmm 152 IRQ_TYPE_LEVEL_LOW>;
 

-- 
2.47.3

