Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528085;
	b=2Syn8nrYQLgbDHAjjuzvcIIQB6p81pO/egEv1I7F5OpwUeNGjpyPBFE4CdZT+OE2P27x
	 Tg8eXGaSfArJY/grDMHnyoZuG+Lb1QZaifbVgRXyp2jSDQMqWiz0aUZDNUXk55UbucOKy
	 gmtczGc1WKA38EFTae1vLaEI/xUjv8zLuySZN/GDT5nscSGw2aKOsCuHmQCMYHyW7921W
	 mwU2B99c4Z8eCz6V9Zk4vN7JG6xSO5yZ5WSfLYasCm27rMIQDkm+cYHvCUFYKJkO/1ns7
	 iLMYyDhWQOWQdcnR9hhOHB8ILjeENvs9cHLq/AbKYxrAbRH4i23fqTYjgrQ06mDcBcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=;
	b=cz+Ar43GwvpcRVq2eOzaPdMqXN86kX/nWcKWAkSEfa0tMrGXGNm6Q7QIjT79wJMiqg0/
	 H4JZt7sOZGxFSseNa4exTqWRN4wFI0irghqx/8aPchVc5wFLqIUcRFFfNbS0oKo+1s+nA
	 1JxJ6g7L7GIFVSbgBShMGDq7fRPkdsuvqHF13Ud2EV+fngpbZlwn0zckLCyt48nwFbBmp
	 HKOlNY54apsB5OyOUs/pqUtR6L2aJnLiaiW86VWIjWQZH4M/hT6PVwYkGUZhwktwxbNZD
	 nPuaFMcx/PXzixnw3+G84DgoZXCPnSfdTlxclZp1kqLeSzz25jhCXCEQeYJ7Ob2i/Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krfK+7OK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DarNkCWl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A87606A685
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A87606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krfK+7OK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DarNkCWl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mV9e2743402
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:08:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=; b=krfK+7OKrixCDGo0
	RDjEy9x+o3PTqWxQ+J0P65w08wdIf47yeo6c36ZLiJQ+IZVydgL0mn+MSi9IrFpN
	MqHRVJcwAhIBfvwNu0M5b/D7pgfK4CGReT16mcLf4yiW06zba9M1xWzTb3QNq9sc
	Pgh6ox7/uOmOR12xacaZPX2sIY5u+7P/RDGgyG2yPMyHCPOuLqPlDPaSg/DJf7Mh
	2N85c+0RlNR3pFfcB5iluO3N7ODu3yJAY3eUaoRZ5FV7ALyW4hqP/rAxHDd6LEnJ
	BQjIoO0/8z8+oQ6jVn8DVRHxv/GXgaHckQaDDDDvG+R8dH0/sh9FZA1pD/2RSdfK
	dgeycQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rugru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:08:03 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbdf41fc50so6087668a91.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 23:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528083; x=1799132883; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=;
        b=DarNkCWlT38Xd588XQ9t2xfuKxbDoUzok7AOIJEKg3/nHcEd8/izhZlW7pp1PiUP4m
         atH0XrgGaqPXli3IfpiRP7xtSG+aVeZ9LR9ie+M4ySXAF8XRzXZP28fIfrbCyRudU5lI
         hB1Ij4PSmE4rQ/ZDy1JV9EPSRh2D5YCkTZpIA1cbKH4EtuCdjyJxKBmhEmp0r4t4JCpz
         DwWVvddLIRyr0c1U8ajIM8HTMc1P35NWkl3z67k2XxuiEjzOQN38kCbcwueBgJVtbFCo
         bNrRp7eG6CftmYB6IFRDVXadCpBGOYTOGELT9DFNIrERj4nomjKOsSZWnqeufX0PBb6+
         A+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528083; x=1799132883;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=;
        b=OSyuqLgpa198+sanR+vdabYvKxqr40U7of+tKkoRapwAbY1N1AfmdHKKkznZ5ogL35
         3jhKiEcSnJyFLeaB0gJSTS2VmwsECNBcgl8Sr1pjEBntKLLfFcPovfK2En054+Z/7dtD
         7kB9yJknY15is/VE9P8+9JThXzXfnNmgXRfrWh4Gr6TeQIfW/TDNA+/BaMqh38ij9TKT
         k3OHSUlIJoXcXVO+xj4uehvSeGqbAHR3UE/zUwsyp2Xz2ekvIiRb05sp9/gSJhikzpl7
         rMHNdZdzuHMBSMDC8le+UQ2vYbXILh2lT8uF6nowjl2FHbHpym35inyq0NvkoE8sr+Uf
         IoHA==
X-Forwarded-Encrypted: i=1; AL+hErG85eY64ey6wVdMjiDbOdcCxeuvBZpNSeN2jTknnI2lvoaphkh+dn9TL59br6VnDOq0QL3eBds8h7nz@vger.kernel.org
X-Gm-Message-State: AB4q+uFctpV/1Neg0ftXdvyQlea90uqROiSmJMMUE4nmEQYxrYKbZ2Bf
	dqJN6ueRDSYLWhYNS2usZ4UTYGQxJY5NCaiaGk2d1sRAM5QShBPzyatGzWp66LXTgEIT0iuflR2
	PExujqWzHG6n15/9Qbiv/E/JE9e5iTN/KC7rZQ6UtgszFKqxL/6OVl/YwHBmUhU/l
X-Gm-Gg: AZFdTZejHH6zjSNnMNA+E6QnB6pSGlTCOifTR7ubzHC5C6aiDGqeoSg+xjhDWqYpMEa
	cHC9wVOjknux8QJ3dw0GtjVeXjXW85p/HuwvmS76KQdlLu2/X8AwZk1O5+6pYOi+tQTlyabQ4A3
	wjoj6cNh1TRwWMeZj2pWCYC8GvVs0HTbnlzaTIsvFrLOKJ0ZsVjeL99ALEIZodQG36kph6De4iO
	dfwEsE+k5dVmZYRnrtifPce/bBLSVXirjTdivuPkmH+ECVrwwprcTo7ebux1OdDArZUulfVDVTU
	sWDEda2RsNlBbraEeuFV6lYWyx0D0n8Rb7SEhT4OoiY/LJwSthj5cV9aHBXMY+cVVWfi9HAWxen
	dbnkK55+VLmTKRhYJsVW5w/M4hmv5skSC7CbpXh9o+Bd5mgP3kvUwSihdq9iMhy+dVVBRAoTY4h
	FCH92NJeRQscCPyK7a
X-Received: by 2002:a17:90b:5590:b0:3bb:761f:5051 with SMTP id 98e67ed59e1d1-3bbbaeb7afdmr19398269a91.4.1798528082944;
        Mon, 28 Dec 2026 23:08:02 -0800 (PST)
X-Received: by 2002:a17:90b:5590:b0:3bb:761f:5051 with SMTP id 98e67ed59e1d1-3bbbaeb7afdmr19398247a91.4.1798528082442;
        Mon, 28 Dec 2026 23:08:02 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:08:02 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:21 +0530
Subject: [PATCH RFC v2 3/6] arm64: dts: qcom: glymur: Add TrustZone
 diagnostic log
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-3-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX4680cE/FubPA
 qY7njsvZAJbwBhGUDq93B9NSxFtLQb5boo607WNH5kr1aPnn88gYjOf8mT1iz3bH8uCNBgeMF8n
 0mzxjxwKVy8SlRh796e3zR5AkH902pwgwJEx+Bl1o/6xULLj8Nv6jkiQVRipY68fTJsx+kW3YeC
 5doaR/qlILJFSJdbZxpsLJHO0VxLiqsOl4PKpV0ffZmqIUlivhE8Bb3vRFhJq/mE9jWsy63+KNQ
 uxP4RAFcmp3Z6icr5PmEfRD5BUXL9UVsJ6FNMCgkR/SIOXzjnEjVxIbUt50ngS/WGNsRzCEFa/A
 Y73vBFwceaiyynHM6BkE7pVS7J/9bTlE+4Er0Pu3WRkZ1mQbGtw6KeMcCl+gOQh8Q8e0LbF3GhJ
 Eb6YZZCDBuvx9VclUD7Kw4j/gHS+DUpTCff1ZDYEvUkMATDN79wGAk5qn2DlzIqZZ6TtJnT0IP6
 EZAt6aw7fZ58zIZQDRg==
X-Proofpoint-ORIG-GUID: xjmfXgrq9ZdmlIH5mbhzNWkde31zDbTO
X-Proofpoint-GUID: xjmfXgrq9ZdmlIH5mbhzNWkde31zDbTO
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b335c53 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=9iXUuzHNIyRbeRGJxRkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX8ZrpemU3wTrh
 WwgaIzaPLyfK2x+W9gBvQDAFB7+oLnDjT84MA1CptlVn5o0SRe/pjC0JEksw2XFnTL1iWciA57X
 T796N85HUK+p9LcJYvLp4XhHs+Awk8o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290028

Describe the IMEM location containing the TrustZone diagnostic buffer
address on Glymur.

The firmware-owned diagnostic buffer is 16 KiB and its address is
published at IMEM offset 0x720.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..5f5be369fb8c 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -8224,7 +8224,7 @@ swao_tpdm_out: endpoint {
 		};
 
 		sram@14680000 {
-			compatible = "qcom,glymur-imem", "mmio-sram";
+			compatible = "qcom,glymur-imem", "mmio-sram", "simple-mfd";
 			reg = <0x0 0x14680000 0x0 0x2c000>;
 			ranges = <0 0 0x14680000 0x2c000>;
 
@@ -8233,6 +8233,12 @@ sram@14680000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			tz-log@720 {
+				compatible = "qcom,tz-log";
+				reg = <0x720 0x8>;
+				qcom,tz-log-size = <0x4000>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.34.1

