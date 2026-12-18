Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568019;
	b=TPUWWMFQIrYPf2UrHxHquBkF+qxGdMSbX4M3FTsXi3JG0YluaY1AX/+ecLCqe2OE2Qmr
	 /bl8y2+/MLI5dge795BBFohxob2ssTG0gXmO9dZFP7MYk0OFz3E7E6IvQKs4hfaSHwQ81
	 aPaejCCk9joTK2MgkzaBo4Q9lQUHm3DcXx1DVSSbjTCV+9WZfcdETuhz1d2fkrum92hSS
	 ATh64GgJbX+e2kifxZeCG80/nm3imTmZ9xG6qsZ6wlEfgm6UfUcHMEjJbHW1FgL0jxG1y
	 49wc8AgYBzco1ROaWKarwzH20za4HrK66QVM7VZmwDvMOVTxtKTEW6k+cX52n2hMr9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
	b=BYeKyesZ6KGOLRJIfgKisYNSdgEaHZWhhcdbjjHpFq0a4CuiSDjrdvX71eK6luwE10GN
	 klfPAEX6cegfrDl7iaaM2+LNrBVLcTg3ObxwSWbhtF0WwDzlzh/17iIAbu7G6IEx6ob75
	 BQ7M85t+00NEiccEUO8u0Xmma3y/x0818WRCL4+SYVjMOEkPC1sxch+a87OrwPILezmQ5
	 scPxf6/jvrRnkP6vpFWmy7UqCM8K218WAKud5LVZuwhb3bJ04QiMPw2QwdLkHIeQwxA+N
	 qutROQhA+Rm+2LB4Z28uwTLVni3FCcvaYSkKqUJK3bSAUaX6gTgj3qIFRR6rSgeCZTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTeG7+RI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=af0BZvFQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5FC606A333
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTeG7+RI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=af0BZvFQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bZwC1306156
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=; b=VTeG7+RIbcTK2NjI
	6G+arwwTp/3RcdAgme/V1MObRYocdlb0cQqLEIM7RRXwFScSYag6J+qVPMufnZHb
	YzVMSl9jbDgHbnAMnuabkYsWsLUPfq8VFY6/8jFH8ajt36gHrhwXyxLTXY2w7NGy
	GRIQOMv01WrP8if4Q/+PCIqQ/NoJibHRzniBzHgY1YRhEpbtQTwJ1SoQAkno0beR
	33h+8sz+Zl52tK1cO5pnYhfbgzKYpCMI7Qjbapwkf5KV05tIoJugl3u500HwE6x3
	rg7f4JKHljGkJr1VUGNnAn42IrBvybdJHZejGkgHd/RcqoEZTgPakD9G0v6gL8vl
	eGadnA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a0pfe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:57 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so1043933a12.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797568017; x=1798172817; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=af0BZvFQ4sGYdP/gjwCIHOLS8CMQY03ITNCuDvH1jaLPP1QN1JECLFsIKLHEwOXhU8
         19/mPxNXvMYpco9NpM9hXTBNE6eLKR8thU1UCfD2hVoCqGopYUmyjRqQGNte5mNyjG4Q
         fFd2EnTuqk6hYqCOaKO8eEvV3G1yTvFj5T3bRYtHwan8OBKq4W4xPAEzBnXJhw57/MNN
         mU2KM1bZN6Tkf7wLwGj4k8r9GROXBmLcud9UHrUINzmblhlYTbI3BmHIIUCiKan3FFA0
         9ujpyI4s9AonShB3vzqsTU0trGSgqOBvTQBg/eR85BDP2dDl0r/5YANEJCd4kHvH1LZQ
         yInw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568017; x=1798172817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=bul6t/9HtFYekkXkXvdXxcsi7TmyN5qhCUDFTmotv4V5NO5LD0tAQJKNGujgqe+qns
         TjhduxdPXT1SvyZ0Rgzvwrb6D7PA54wNz0/WajC9GY8QptcqhONFsK1/2WQ/NAJDEbzg
         Mu7hCfkmuHvGCdZ4u4MpZyabPuis/7jHkMMkcnue7tcVVVHQRO5thBvawIwOn2VFP8mj
         nDRNL4E1LWX+xZ9sVTxrXPUpGhYYP7tcvDd9dugpInCL7HtYo8XwnZ/XUYf89gzvOdHr
         HF9h/3iAWrrixc8U7QIDjNFHBKI4JZh5V/daoxrC3s5bfWk+Uh68m4AVOu4D1eSvmbaX
         cI1Q==
X-Gm-Message-State: AB4q+uEzeumlqrvSeeBTTzCJF2P5VvRyQmvihN7zBDJUpr3VLD/FK9uw
	Cl7kbHe86GnmMcXNiEaZijL3id0N2sZNOg4PxvDit1xn4NQknc76KnZZjHpwIxeEN2/seMmWIER
	GzVvCJYnyxg/D97/UbXV7tEjmWHmr0D3p5WIRjk1bp6AKbMaEULDjGal73ozM4uHz
X-Gm-Gg: AZFdTZczvU7BBTtSI0yNPgsqyDWNHW9K84ADmI3amOPc64o6YLDGNyaHy71HT+i/4W/
	fpSnxDgWBv9XV06yydlvntQuQDmC3QsUDnsS0yAAjeaGc7Tnmr0m5Dg9Bfupkh8IWWbNFyw1lH1
	CDqDRcyBIrJzMGV0g+bhemtluJrCPAYNT+iIhicmeD5S2Z5PdnjBhsAkzkz2607G9qHD2wF7MG5
	roSei8mvp+0ma6RRUoSNAs108rClFnC1t0+x8zO4zpQ3qtupPqHgnjKyis5LKAVewe34CY501nM
	Z3ujgi6tNnQ4RvfoYdyNtcSKXHkVn+/+lPrcq415gLOWtlgdSfnNLKbQoVq9XAFivo4G+GiT/Zu
	7EbSQWwv4h4EEz8IudBN3YeLw7d0VY/nHPFmxT7G5fAvtupJWdDQH5Xs8PHXt3GCDlfvZFZb5pG
	0pbMvIERNjpuTwV6EI
X-Received: by 2002:a05:6a20:3d21:b0:425:63cc:4073 with SMTP id adf61e73a8af0-429e97acc3dmr3694218637.16.1797568017367;
        Thu, 17 Dec 2026 20:26:57 -0800 (PST)
X-Received: by 2002:a05:6a20:3d21:b0:425:63cc:4073 with SMTP id adf61e73a8af0-429e97acc3dmr3694200637.16.1797568016916;
        Thu, 17 Dec 2026 20:26:56 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm7249657a12.10.2026.12.17.20.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:26:56 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:26:41 +0800
Subject: [PATCH v9 3/3] MAINTAINERS: add entry for Qualcomm EUI-48 MAC
 address nvmem layout driver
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
Message-Id: <20261218-nvmem-byte-mask-for-split-macaddr-v9-3-9529640df916@oss.qualcomm.com>
References: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
In-Reply-To: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797568002; l=928;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=/+JvHM6Wl8EeXm8roM3gQ/YnlkfwDbKHSPCteerji04=;
 b=FXVA1905uoeBYhcJK9dvhlSKxz8dXDVB34jN1/Ls3LcwaY+CR6e5DWV5alfeXZaE32F3xVj71
 g/V+uB20cvKDQPVpjmT0QziDavwcBwXllxGbSJdHVlJUI8VadduoaAu
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24b611 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qCPC6I2CVHPiZw1uUvgA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX3ZYKyVCZFzcN
 TtbjhHEanNT3uikIkr/gGvpg9ygykv5wYSfzeaDHsDo6DEjFmLcc7c9VhH/R8wJmmuD3CxhVBLc
 hP+/PTdrxj8CSwCWWfqUuoONZ4bU0Utbhm7bxf26V+JxKEE+jqWBMkm87lujYmBV5kF2ZaFu4P7
 IOjLGTYbZ3vKebs9F3Bc5eBVfZERcqmoC0IFpWWqtVzzBQ8pe3dRn60jsIcjASvDJtIhvxBhXy9
 V3XuPuRY/JNxWyL7lY/jLgMMn6IDYwUyNFg4mg6xcxBW8zjDFze1rRvxCpf58H049E1ZSn3hI+x
 N88Y0SSw5I2rkbeBg97UdHmLKW2gDTbd8rBcVW2Tdh1BBNWHBz/blS1Y9+Uhv6N9CtkDWkwqAtR
 DvbIAFF+1XX1tlMe16kgu0XvkjR6oU3HMsGnTd3McFnjZjM6JLGeCjyW/2DkleAOQAuh7kcdXON
 nEiEvvRtziBHHRyr76w==
X-Proofpoint-ORIG-GUID: uViAQG86AS_hH5HBircbmnmXBaGdMsoH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX56mSFYr3h09y
 buHX+xFts7Cyv0flcSmSzOuz4xa8B5vTOhSuFdrTUsoJHoT+C1fWUC684KcgXOfhGGHC45a+gSr
 qbhkzmol7Qvt4b4b2v2eeLuR5xN6COg=
X-Proofpoint-GUID: uViAQG86AS_hH5HBircbmnmXBaGdMsoH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180017

Add a MAINTAINERS entry for the new Qualcomm EUI-48 address nvmem layout
driver and its DT binding.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index fe23913b1e43..f71b21a50762 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23041,6 +23041,12 @@ F:	Documentation/devicetree/bindings/net/qcom,ethqos.yaml
 F:	Documentation/devicetree/bindings/net/qcom,sa8255p-ethqos.yaml
 F:	drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
 
+QUALCOMM EUI-48 ADDRESS NVMEM LAYOUT DRIVER
+M:	Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
+F:	drivers/nvmem/layouts/qcom-eui48-addr.c
+
 QUALCOMM FASTRPC DRIVER
 M:	Srinivas Kandagatla <srini@kernel.org>
 R:	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

-- 
2.34.1

