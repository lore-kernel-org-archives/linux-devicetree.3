Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492939;
	b=doU+BFsU6Qd269XupeBjWp6Hb9uqCDecalExsUnUxbBLFg7t4vtoE0q0IQD2xi8FT67o
	 eDUewpvyrhbMCmWxUBHbA/km6s28opLwYJg16o8lzIFOhkROhjBWKjxA0Khv6t8cEpWO5
	 HCGKOKrHSxjOqchXVSd9qsgwE6h00Ct+PuCeeWH7W+6RZfTvinTelphK1X3oG9H6dQDl6
	 q/qPu97MSBqKDHieCqWTEw+K0IxjVB2f6dLHgODHkneM+noLaeVov3ev2CXhrIE8V8sO7
	 ch2mawnVIKDGIc0iAiywygaD88AgqYaj4rf4ZqAKliUosuO3A27tLdp5nN2jVGpn6Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d+Dn69AF5phT0VTGZuHEtB1vbF1+OUV7QggIT5vKzwI=;
	b=4fYkwJvxoH6H/b2a7KV9j4ROpu61UBi/o0rKkotuhnIYpe7uBd4Vj2FkyatkrbI3+ZZF
	 FzWfz/yTVHSNAp7oDXrH6R/dpgJarM/iFWgdn9ovOAw0V6sk5B28VhfC9he8sAvoW87+X
	 RpP2V2Rae44UM57HY4/xVI8BRkYxrt6xKiBEaz8VW7AAwuxwWz9UDJDYXaaR5uPhXlwo+
	 90bDTH5qPIdcih4RUdVU0Lsi2Tjxd/SU0lwwQ5H9EAulm9p/Y6DoOwW1SOcjqoUXKHeY+
	 QswfUHMXdw+TpKji6sfMr9WWSxveux9eejfrH4x8Heg6f2LtMjs3JAKpVIzQ9TM1few==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fx8HBbGc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewiradTZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B1F606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B1F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fx8HBbGc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ewiradTZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bCeL1849572
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:35:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=d+Dn69AF5phT0VTGZuHEtB
	1vbF1+OUV7QggIT5vKzwI=; b=Fx8HBbGcjnXytheBCZkvvwed2qyRegsSdXpxZH
	axAcQC+vokZXETdpiNFJ+WMe1C0662ALUSIURBffUG3Tyz4c2NB/sl15bnD82oKl
	qdkWAKckM0O1d83Z91+rDq/rSX5gzMNRuauy9YGVyEZ8r6fXADNt4L4a8J/Do6nV
	kiweT8Zhar3aqtcL/gH1x7XzhGUeTVnGD2ANgaSJ0uAxlt98XzGYUVGsfYbOZ2Ts
	e17qSi/FzJ86EBxc1Vl8fQyHscWKjMw8F1OKESknkU3p83mTMxB4XYjIqn0af1vb
	GYHQT3Vd+G4ZDy6aiyjarIux3oeVwHxlHW6p42YjwbsCWdXA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxk574-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:35:38 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so413816a91.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 23:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492938; x=1798097738; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+Dn69AF5phT0VTGZuHEtB1vbF1+OUV7QggIT5vKzwI=;
        b=ewiradTZdsVgKt6izjSd4ylyT99q94o8qepXqpvJY1fjAQFVFwcfCN9pavVyfwQ+o6
         vo+1e8fsSJS4aKrpFV5/7JGp/IHlodtIFiS5eGaS8+upRGWCmpChpLTWOBgbXakaqjjb
         LJ6X0Rx3PnBFpuBm5+gZzeKzeLzZSkHnwknoqEBt2oiHOpf9UPp/hiUloIZ9onBfZ1Bz
         K2lIVJsxAGeJ5wnDuXRAMdfZkOhYyNmciAIxoW65rew1KNdqwlBBAdV4qw997FRx47T+
         TtIPF6v4p1h3+OyZAwhwC+bpafajw7mRSLNvWaiY+dPdht1p8Ww2CSmy2am4hoJAmrl3
         TShQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492938; x=1798097738;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d+Dn69AF5phT0VTGZuHEtB1vbF1+OUV7QggIT5vKzwI=;
        b=Ft+d9vPxKL/F2I33yFrpXUKD6N25t8rhaVuISZDI/BkISg8wwiCeHnv2TO+o++Y4eU
         /w/IOjrOZ0Ygjl8ytsCDNOTz5+od7BjhRoyfQIDrAi46G6UzR80rETFiwji/rzbnX8OT
         0aQbK/ARrfyzZvk7NciXXuYTQHryUXucahTmqTVyzb0ZhZGdgAlRz7cunXcHSN6kb3F8
         RY0RDf+fdaDH9haOvudtbsLjjalFNcrgUQxBGfaxbYvWrsaSfpJvsbKJO3lILca3vNg5
         cmQHnwvNLLVqjREY3pCW20Vu0gWeG3YV4mvA0HRkur9HCL4lHfe3w+XT9bMQdnP4wlzb
         LZFA==
X-Forwarded-Encrypted: i=1; AL+hErHFShOPpO05kzvFxJ7vJyqa6Iz3vdMR6LU6CnYNJkALB3Nxr42re2R86Bf/SOKjkDTj9GI9bbsgKi0S@vger.kernel.org
X-Gm-Message-State: AB4q+uFgvf5D7jYkJc9CbFa6zS0eLF5ZWyB5OmyStTaCDE/J9dybownQ
	zFBaCwBANuZBYVCbpOhL85wR4+FFWaXSvI09Xr3hd49jnVMJBNupce5caht+ypz6Yy0GT6qNLuZ
	PJXQB8Rt7/DuqjA+CD4mZBDkEnvBIvyRIC4e7gOSdpTiUx/F3Siv7TLWQETk9fDK/
X-Gm-Gg: AZFdTZcyPAFBrlVtRQPKe1onTXWNP95pz6sTnAZQe+dhvtxmus8Ld9NbgmCDHS7pGbp
	N/NfN7KSGXjR926RDwpp3KLGzt3L0W6INeDZkIOLTPzyC8RFgnhLUd30eRbXRKeqQ7986OqUcSy
	A/LTOGiSHc/ycYtvUI5hgs0ZQtnHppdxEOTHIBZ3EmLY/Eppc/HvMhBNbnS5HeWYPfbxiyoUMvb
	nvANvr9+rL7sW7WJTvyRohUWqBjsca39BKafGIcjEtCXClYAR43wmVSf6TOL7YnH8VU2+0BeMQ9
	XgtiR+MciuSzYu3fOzSBfk6qHc2hcglCJuXrBSgF0XEqBS+hq5jTXv2uoaaiKxXT2wORUlIJ5or
	Tl1tBgatgT3tBVXJTQGGrBCWEcWvsEGDcI15LPhxbj4O5oCob2GAofNUqRlCEkY0hnK59KYB4pb
	vqMNn3Taq2j0gxWsr5hAQD
X-Received: by 2002:a17:90a:e7cd:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b96ff7d706mr746655a91.26.1797492938023;
        Wed, 16 Dec 2026 23:35:38 -0800 (PST)
X-Received: by 2002:a17:90a:e7cd:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b96ff7d706mr746638a91.26.1797492937558;
        Wed, 16 Dec 2026 23:35:37 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm28798225ad.25.2026.12.16.23.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:35:37 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:05:30 +0530
Subject: [PATCH] arm64: dts: qcom: sm8750: Add UFS MCQ and MSI support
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
Message-Id: <20261217-ufs-mcq-msi-sm8750-kaanapali-v1-1-70f0c49f65c9@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMGQI2sC/yXMwQ6CMAwA0F8hPduEzTCIv2I81K3Tqpu4CiEh/
 LtTj+/yVlAuwgqHZoXCs6g8c4XZNeCvlC+MEqrBttYZa3qcomLyL0wqqGnouxbvRJlGegjureU
 uDC44E6EWY+Eoy68/nv7W6Xxj//6esG0fIY5/d4AAAAA=
X-Change-ID: 20261217-ufs-mcq-msi-sm8750-kaanapali-322e5d86d61f
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Nitin Rawat <nitin.rawat@oss.qualcomm.com>,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1762;
 i=giri.goriparthi@oss.qualcomm.com; h=from:subject:message-id;
 bh=9hGBSFOMGywWpb5J7CqQrtoPIalzbPTMl1mh3pwCcZY=;
 b=owGbwMvMwCVWK/tGvsrB6SzjabUkhmzlCUerrG3Vezc0H5Q/3b38gHtYsHid30tzdf2MICavU
 xceuzJ0lLIwiHExyIopsuQu3fTO9EBG3q6bfswwc1iZQIYwcHEKwES81jEyvLB0ehu0I6PI9e7+
 nWd9uq4EWc5JKXih1SG/VHz9BO4jZxgZtoTE1yrbW/5JM3ooq79UfWnCZc9fFdxlVs0vq3SO/9R
 gAgA=
X-Developer-Key: i=giri.goriparthi@oss.qualcomm.com; a=openpgp;
 fpr=6DA5B2EE35C0686EBAD94E037D1DEC1F7A4042CD
X-Proofpoint-GUID: vTHS5OsXowMdfOqA6BeiTcbB1qiRud_K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX+1hA+OxNWU9P
 CKM1QpPszWs2v5C5t63BVHp/HfwHftzQtWrxpHswb9k32e5YIvRjdwcxh0puJOnSbKu/7sWQk2p
 GwyCGAVyzj0VgyJCNqP1eB7VeQrfT+k=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b2390ca cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=4Ipm73td55vxhAJ57gcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfXwgmTG+wcVOHV
 6F1dtt5H3jUKGdLdHoNWU/L8HvpK3Jn8YJGJqdFTzYhiPd3bc8J6OQIMFOX0JNKpOR3Miv8wahn
 /MXk1R2gDNi6eO9iNDo5ZYFVO2wRyIZW/KgftAsEZiWy3HPJobAE7VM9viSVQ/xYeNpQxAsFg0F
 gpTkB9oRT5gIfwTfP40ydmFmcNe+phOabGYLkoLkugL+htpcNUxealAeW1MFMlyFKvWg+FMjRNl
 hFpovQK2KVUQjmRnSAW6PEJT9/YwPxnD6nmHPQkvJM7Yt/o2d2yJAfDXuaBqaB1O7BIKtNzeZfh
 V2QC6t0jFvzXfbNE4u2xaqe3AIydHRR3+CMSf1XmJcNa/SplxHPlNzL1oJnnxxwnGyJqsOv/zdv
 KdRKNya4y+GFpfOccgXQB3au7s00vaq4/azeuFHo3o7oV/4NMBfoUPL16xW687/OSn+JtYBtPeI
 4vqJTZ9646O4Pur3lyQ==
X-Proofpoint-ORIG-GUID: vTHS5OsXowMdfOqA6BeiTcbB1qiRud_K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170029

Add the Multi-Circular Queue (MCQ) register region and MSI parent
configuration to the UFS host controller node on the SM8750 platform.

The UFS controller on SM8750 supports MCQ mode which requires a second
register region in addition to the standard UFSHC registers.

Additionally, wire up the GIC ITS as the MSI parent for the UFS
controller, enabling MSI-based interrupt delivery for improved performance
over legacy level-triggered interrupts.

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
Enable Multi Circular Queue (MCQ) mode and MSI based interrupt handling for
the UFS host controller on the SM8750 SoC.
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf..beb526055824 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -6130,7 +6130,10 @@ ufs_mem_phy: phy@1d80000 {
 
 		ufs_mem_hc: ufs@1d84000 {
 			compatible = "qcom,sm8750-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
-			reg = <0x0 0x01d84000 0x0 0x3000>;
+			reg = <0x0 0x01d84000 0x0 0x3000>,
+			      <0x0 0x01da0000 0x0 0x15000>;
+			reg-names = "std",
+				    "mcq";
 
 			interrupts = <GIC_SPI 265 IRQ_TYPE_LEVEL_HIGH>;
 
@@ -6168,6 +6171,7 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			iommus = <&apps_smmu 0x60 0>;
 			dma-coherent;
+			msi-parent = <&gic_its 0x60>;
 
 			lanes-per-direction = <2>;
 

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-ufs-mcq-msi-sm8750-kaanapali-322e5d86d61f

Best regards,
--  
Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>

