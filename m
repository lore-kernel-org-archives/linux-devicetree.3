Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407304;
	b=x4CpzmKxL+imlJjVEgGkNQONUvtLV/F983gn96ors1DD7ogYqjQUc9wRw8i1L09NCKNc
	 oBt9W83OVW4qfMTdLQYqZ3WmYq8HeAI45j/0x2xjcqFxofHyYNAmNhZMEOLaHldiNeF0N
	 QgcOnFaoXYAW9G9RawAhU2ofWeoIyIbETX6fZGiGicf9b7Hv5uKNsnco0Yf/KaqZwM/NF
	 AFDMGycusGH4zQ2bet3jh1KTe9HbBPrsgdWlljK1yuPIMDgRy13r95xN0lVi332qVE6a1
	 gUFXz30yj+vzg5vzTIO8BMdcX8w6M+Ut8NPXG/jzY3e9D7e0Vl9ffFeiXr8cVifsTPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5YEgtcxBqA=;
	b=VniJcB+lPpccY+6mCXzP0LlMVo90VuP+45W1KD50TUPNb5ysw2aD35YG3OpS6/fXzkZj
	 TpgvRDv11CWoQFgljC5LrydmfKsi2Pm9yLXJGk46PQEqdQ633S5Ai7pzrqffjPh+Dx5Ok
	 6Vkw/yycq+FH3jRx+cYI8jSENWgQjNb7V8NEaza8ONexxXc4VoOM59r7DZ1mju3/tB22J
	 zgu65N7i1P92b1tEM3uif05fapNIj5WzA0V+xlajuz/TqU8I0EuI8825PZZTCrPKOzj6/
	 lN2Dp76whnOplUC6p4SDskphyhCtkNaCJPS4BJSCBQi46+4Lu4aR/gyybHYt/sVlADQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtMhX7A0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a1cGCQtH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D27606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtMhX7A0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a1cGCQtH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7NrxX1573699
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5Y
	EgtcxBqA=; b=VtMhX7A0f7itdQ6YVSoOxOZRW5zWSpOyXLj/Mb43Owy0bf1oAEC
	mPabUPqLo6hw/nhc889rQYfB1ASfqrmestRASeUyne9NE8CxNAuhb2NQRNoN9VYh
	S9AmftNLaaQ/lp230F+3Ts+D8ZRzlHAUNwSWpaA3V55FBZ6K1EOsrKj6Yu+55f+R
	/hArkxRGBEn1qbBMiEjEkqXVJVDE94ej1pdw2oWW4rdyaNTIXALHDcTjtIqoeJJo
	G18Y5WQfrwvWi+7lErAy6k64l4d+8nnzdASwLGQszb6E+JiDZoDcmhYSR1lMdv3z
	L6FXH5gLFX+qiEMAuucoPvNMCMJrX+yBKow==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8umbh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4be864bd5so313261a91.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407302; x=1798012102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5YEgtcxBqA=;
        b=a1cGCQtH9zYsZ1MSFu/opJ1VQfyUpxqn6Qb6Qt0zW1pBuccEOH+ZSj7E3GwGMWY8P0
         7WhHstpjDodwqx9O+ro1DAExcMMWcaJzM/+Sm+ms77iSoD/K0ptxpGsrSjH371/xuo87
         54wspNvcJmPFz2M04UsGavIyGvuRc0yN96wklIAOyV4USOQSR5iHsNg0zOrY7fN94Xzs
         HUq1vk6HISNEvnRqNd2WQYssIPXPe8MpmAyPH8Q4/l8qvWJbbZsZ4bFsOQ/JT5ef7R0y
         wQ6Q/BU9ARXHcFgmVMdQJ+Xb92PbO00jR/7XTyQH5HwMhJw28CwFB1NNyN8Hw/93GqBs
         nt4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407302; x=1798012102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5YEgtcxBqA=;
        b=rW1Zd7n7Pb5L7Mny2/ngpQSTmf9ZYCKh1zmXelKKVa10xu/QRxPpPES3/JDbOp5Kh5
         HbdV3sAbId/Z6xVRp/8StuTSYaZmdTxCHq+og3q9syhKCDl5FyLJFqPKrkkEN2z6f/Qo
         UxokuYswFm9x5JkqtpMMNrjlbm5D6X4xGlF5BXTK3l0pqvW4JNWmDYTsPuZQ2onKWDqW
         hvlAMkf8Fype9fjEuxi2OPRHxU63KqsQUSMkMqaXEVQY7HB99KAOxZhLsUOLdG4db+lC
         Mo8giEgXLsyiHEf6S/6aava/oUuNVUPvVFuLlT0TtxZ/o4NE1mksjVWbNkYvtOsxSEst
         cCrg==
X-Forwarded-Encrypted: i=1; AL+hErEtwrGFMughYcCHDb/H1zLuGBuaMmptMVtQPOJytv1BuYrGDMMsUpm3kpaheDYkAYqdYF0+bjO5XcxC@vger.kernel.org
X-Gm-Message-State: AB4q+uF6X9npcZXzbGTwZiMjRy9h/cGITx8LFOU3L0b3QdcYsRiRpkmi
	qPk92GygXvsQBQKHykhGVGOEAVB4lqeeKs/nW0xfYRnKIz2Cr8x73eY26YQQHBEs6s5ogc3wwJ7
	GP96SOJOCvBpQOZFBePrzbAFgg1zZMzsH+X5xACtItUbolwPRT7z9i2A5+eO/ktv3zxGMf2h8
X-Gm-Gg: AZFdTZdKL4jS/39wWdH6qoy3vmFQcZuzLfq42HY6ugG771QyiHayTS6f6+3lgHfT9W0
	ph8ZzCuzelJyXsD7F50uSgcrv3ekpjaH5D1dy1RgWZ/gB7YVr0DnK8JdDcmtCfWz7dxz7nIaePz
	57Ko+t6eOK5x0GKuhSGW5+J0k8kJltfJ+Ogp+vczLkfCxlkx42x4asyMug15+0fFyNjnQ8oc43J
	s0Z40T1huOH8BGSdRtxektXghbmHzHeDkodjtkwUALtfqO3GA1LGHB5peso3MNhuVANsCz171kV
	l3bDNuxD3QkesWZ8SKaSwV4E7CCmRo0erlSnk8rESagzwEoplXymS45TgB2LDLu2u7jB3pwTTqy
	BxEuScO7uGgDDqvt2Ism4Iwru8vtTjp7jmVRjN1FN7zROK7QyffuaBEqI1wP22pnzHkJO2ZJQxW
	q+I1rWPK3IpeXXNDGSkWVdnEl6Ibi2Xcjhr2U99XcEwJvQOTjObUvrhFV6ZGRAprlWJNmdSHtF6
	J6Uhg==
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b946057994mr3231571a91.4.1797407301750;
        Tue, 15 Dec 2026 23:48:21 -0800 (PST)
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b946057994mr3231541a91.4.1797407301254;
        Tue, 15 Dec 2026 23:48:21 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab763bdsm4410585b3a.56.2026.12.15.23.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:20 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: "Martin K . Petersen" <mkp@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] scsi: ufs: dt-bindings: Add compatible for SA7255P UFS Host Controller
Date: Wed, 16 Dec 2026 13:18:09 +0530
Message-Id: <54889078481dba90f31a794aae19ef81b0fc813c.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b224246 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ld1VxiVWUvbaCiqNsT4A:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 4v_ev2MYWLSCDN7-xVVZDJLOZ3veqQqT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX3HVqA1PEVA3u
 gENfJ+RaWP/kYJo733u4i/oxvTzR+kpKvinGyERfmPUTl2MWtdukL5nvQ7Lr11Cx18UgGyGhcRF
 eUogrWYfg9siJVdos3tfdY41xnDjwYw=
X-Proofpoint-ORIG-GUID: 4v_ev2MYWLSCDN7-xVVZDJLOZ3veqQqT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX/fVPHNSbthKq
 AekTXBoPF7M93PnnQgDjriJdUshIXsxDRP/F4ZBrRNY1tej/70ZSBcR6+zVBL10qQ3heZoXXAnx
 zPtwLDeOIcmdRBViu+R1VrumeV4xWyl5PwBfunuEKm15PnEl3HL552BwDHWx8b7facEmll+sLZz
 j0gyKy3W0KaIHbllvDqCkOIOgCeJs+pcEDFu6ldWVyTgzu4tTJiyOQiEj3ExO0vU/9pO+Xvhvk0
 QDN2G3AMGmCBkl2Fgr//ay+7S0a1sXJq1XHN+rETDVLiBznVKo89WL6vl6RwV+ZBpS8oADVEEBB
 L2KKBPYqnNoj4aWhppRNuR9IVGR9MhzT+03sBOHlHs97dcuW0cMG7Lyd9OZp7buK0MB84qgGLiv
 15Iugj4I9xOYtmj43HqAplL6PlRwX4ywpdfIPeZhJY97mJZsNhi82wAVv6DUSDisSFJnab8CK+H
 /ND6UcNQFdzfMO8VmSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

SA7255P is the automotive variant of the Monaco SoC. Like SA8255P, its
platform firmware implements an SCMI server that manages UFS resources
such as the PHY, clocks, regulators and resets via the SCMI power
protocol. As a result, the OS-visible DT only describes the controller's
MMIO, interrupt, IOMMU and power-domain interfaces, making SA8255P the
appropriate fallback compatible.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
index d87b2b1f1540..0044cf513ee7 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
@@ -15,6 +15,7 @@ properties:
       - const: qcom,sa8255p-ufshc
       - items:
           - enum:
+              - qcom,sa7255p-ufshc
               - qcom,sa8787p-ufshc
               - qcom,sa8797p-ufshc
           - const: qcom,sa8255p-ufshc

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

