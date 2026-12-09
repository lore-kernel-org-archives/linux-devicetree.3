Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799845;
	b=2oEsrhqkYw0BEUENUhCYw9E+PXLUWstkb1athhvxGJ2ArsYNUld5RGMxno7maZd/xy/g
	 sT+DWoVEnp9ijtchYQK4KzHg4nKpxY9E+IrV4GHb7ToX830a/eDja/O8rU+xEiKpT329X
	 UrZv0azpeb68gmJl+h1jb5jTKbIZ8ByZ2HQFfDcZNEGctNCOZlA8Ivad7lsgk2bgBdHS+
	 e+dOtCWJgwosaqcx6CMjXaQb0AYwk1ylA8XSZ1TyV4iKnIHAQ78KQkHWYWOM7bSfjVJzp
	 Q3IgYowqdiahzqckVlZJtX5rQFoZIaMyeMi7gPoEF7lHlFIIrSrrd4DSAiaxWc4Xc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XGh3/vOSLhu7bOGMJcv/A74YqdD7sTcDX1snt4L+7QI=;
	b=hpe8MRXB04olNwjLnVprDXfmIbU/2Si0T779D+2bM8fYquFaMlgfQjzQm6H0PvvBAB5t
	 JoAjvOEL6BXtKqaIe97yYJJUHK8QE9/XHmERVEoqFn59wrQYM3xUjWBCynrB8yJK6fcew
	 oiIkkDqs3F7ddOJRftpTNdUovk91dTetMk6I94agbQsAIOGmqiyKUs6KZXjMMluFFUAGV
	 flk9Vgn8WqMQ8BiOfaZCYXqCGmHFFVkXvd+pEmlzIpOyXq4dmCj72UOBxi9ReOrgknecS
	 oducWaw4ShTKWNthKzyGc8Eov+w/q37MOVthIdKkIWK4BXKkYddPdNElzP2lctEcMlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMxMI3BH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Otdygh54;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884AA606A336
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 884AA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMxMI3BH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Otdygh54
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94IewH3868109
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 07:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=XGh3/vOSLhu7bOGMJcv/A7
	4YqdD7sTcDX1snt4L+7QI=; b=iMxMI3BHVEiB9Tvan7UwekV+oCfkWhIc2+/xw3
	RGt/VdtBGJCl1O+DO7pEkxxIH77cpLThVvwqHggFiRks5wd4RZyCIAkXn+H+SV7P
	tspUccQHLvTpwOSPsREDIJomDHAKCOwfnFmRK9AXo/aiThpoRvSh/tjuEguwYBSF
	+6JgTIkcZWW8MW4q3jgh0+Frr+qZ2ZOQHvqdWzmRQ8h20sDi0ZEMT3/pv9Pi/FnT
	1sB4ymZOI4OkE+tWj0b2oPib/ynvYvAJr4KmhQoGVUhLW6GWw9Q//y4sD4lxdjAv
	pmmEGqbk9h8GlrWrYjIcq3/ZXv4pcVatd2QPbGRqO8Rt2Mfw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1aay3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:04:03 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b56c696405so2097455c88.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799842; x=1797404642; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XGh3/vOSLhu7bOGMJcv/A74YqdD7sTcDX1snt4L+7QI=;
        b=Otdygh54MY7vsLQJ++VFphJdxU1hIr8tiK3FPglgW+uZkDakS10X9p8aP6lpcjaa2X
         +rxxJIGdXw3EjhUeonH9rkvKefZWsK8fv1Ip+7AEHcZBXO9sEzLOxD2+3sGa74aJq/wz
         LDfNVQz1pZ32xrPPrBhun3nGLHE7N4Nlp0zKUP/pUuuMYyysVwZZZQkxKMjG5QrUiOdA
         LSdZ5OsOY42PL/uRtq1vjuRZY8nuMOGUHHJfyIg3jRFeA1hBJAxJDrarqZZXqn2hdZkv
         yWPS4YJ7B2DES3UP2sVtP50iVi6n9jnVmapAiPRw7K0U6S9Azf+TooPTX1SfNIZS8o7q
         aOoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799842; x=1797404642;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XGh3/vOSLhu7bOGMJcv/A74YqdD7sTcDX1snt4L+7QI=;
        b=yPztHvZgZYBOHjWmI+cmFWCUVix0KlxhGepJCdyivqPAZYKx0E40I9J+7ACQIp9zvJ
         D+tMQzciZdpx5RvgoMmJ+KLX5Iyrjv7QNkwcQy5yg0Cky7ZN7SmzhjhfBC/SaNwyiXjS
         ohVBZvkFRNJQV2gHFuFltycHJE7tmD8M7wRRjx3Kc8b6+0EMBJRrhmdRybS7MO5yX8Xo
         eGSd//SbzIPsrnlKYI4kNyMG2GnL+qR9u/92/DpvQLiNI0cBjsTO9c/fg52rOdoT4bOW
         1UzrlOZ+qDWMer+yW2g2yja9ukh03bpcXAAOM6OYowP7eEC/BITSA8kfoeqVLYeD/Jco
         EMLQ==
X-Forwarded-Encrypted: i=1; AL+hErECLwwmS2+Zvx1PQFEXCyuxFRwLuE3beyg6HDo0chR+zUxdk/n//78jfSFm3Hkjz8dZ0ai9kYDL5on3@vger.kernel.org
X-Gm-Message-State: APuU4Z8+V6uKbN2UyuPDFUGoXkSxi7GYpVREewZVaLvOzjUChWGFpnpi
	eGGuLI8sNcLW+tS6VfvVpJFardLdbMZmwCTQtIZ1hMxkhvbVnS2HFcSV3+Ty3BEr3riSa6zj7TM
	RoiFZm25+ASRzqZ8EpVawkJUiI136rHBzNt+FgB/u1ETgrwY0E9Uu4YkfFWa6UeLX
X-Gm-Gg: AZFdTZfUU11NAZrZp9rdAE5JJ75NaioTYA0ld3SpvhzXM/m4v3tHD4gkAgKEUepVbrr
	qH96cnXA1lW0r7hRSxTgEZZNhwvgJwV1M3Y7TRENdnbZdQqhVYw9Z/nKpWwXccxnKkvdIoe7vDD
	X7LNbHKLM27me3v1ZQqXx7ZTyQiwFVNUjTMsBK4bQ7wRKARpLMTSL+V/mdTzO2PVKaPLtHMfEWF
	5I456Rl8NSluwZ1jmGlgVAniX7nvY7qHFt39jPnNEqh++cNlU8D71xEq9x9Y8Cpl1xc2ExeK1cJ
	MYhkryspAe+Zsa/2xOPvWwU7ECLRId7u6TBoTKV2JFGgEL0zKbT5FOmnwpT/0oh61jrnMSA3PV4
	3aP3+UHkKE1p7F7mrX2Wg2aPswyshoTFH+LVzI9/5mUbUbBoUHKI3BuGOIFU1H4wecYxatJ/ARI
	+bOIgKGu68Jg==
X-Received: by 2002:a05:701b:21ce:b0:167:d73a:e994 with SMTP id a92af1059eb24-1b5fe8a7aaamr1358530c88.24.1796799842148;
        Tue, 08 Dec 2026 23:04:02 -0800 (PST)
X-Received: by 2002:a05:701b:21ce:b0:167:d73a:e994 with SMTP id a92af1059eb24-1b5fe8a7aaamr1358493c88.24.1796799841581;
        Tue, 08 Dec 2026 23:04:01 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:01 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Subject: [PATCH v3 0/3] ufs-qcom: Add specified gear support for multi gear
 scaling
Date: Wed, 09 Dec 2026 12:33:42 +0530
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAE/9GGsC/4WOQQqDMBBFryJZdyRGkbar3qO4SOKoU9TUjJEW8
 e6Nlq67GXjw/3+zCkZPyOKarMLjQkxujJCfEmE7PbYIVEcWSqoyUzIDU0BoGCbrBhhCPxO0qD2
 w1T2NLeQS5VnVUqMpRRx5emzodQju1Zc5mAfaeV/dEx3x7Pz7+GBRe+4nU/9kiwIJqBosrLGYX
 eqbY06noPtYGNJ4RLVt2wdSXfD45QAAAA==
X-Change-ID: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Ziqi Chen <ziqi.chen@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: dRfqdJqhiyale7cjVEo-Zy22c04wCww2
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18fd63 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ejdP1yvUa2r2zdMQHI4A:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX3DDxb9qEp8cf
 kjbf4IPsE4nhj8m7r6iOacE2N2xAp7bbHxYH7k+CoTguTleJS2mal6LZ+X+4hgjza2Vj33z80M3
 xQhAWWcQHlm4u51TkvitHtwlETcGCIRwqMqTwxvhoTQFKemQwrPME1YezDp1SPtZ+tVF+hfXsjJ
 kijFa+H7v9LdLDo9v37F2TLM8B25wwsTS9FOdJEn/RhjcAa7W1C9xp465LJLi+BxkeJLL6BXU9E
 BwHatdaZzE3N6+0HxGusqbRngeQoxBB0BONohYbw1k14FrxbnsQ0feVTyKNn5wC1uc2cxPwk943
 o5rI43mHlxrsTsFRYLmA7rDSIikmZ5UBmoCxjC9IgYMoJyQUkdx45uaU7m8YdXAp8Wi2vBG7Vpa
 NPgRhjoS6dckgvWL3MiUPwPAO1VK3y7sRQGOMro1OEYXCDLBnT3/DZyJ7OPXl8Vci7PziuI2VF1
 igL+vhpH5MDoQGjB1xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX3lWy6xQkAj5u
 k7fTLixUvp8bbOVTTtZxcKS2NSurBDfG6Nbpl/UP/OHuVJEAa+Dv0atoz9Sc5mbq5IjZjV1d4OU
 guM2MvneSlbPBBjhrjIh9BOOgl3O+UE=
X-Proofpoint-GUID: dRfqdJqhiyale7cjVEo-Zy22c04wCww2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024

This patch series adds support for configuring UFS gear speeds on a
per-OPP frequency basis for Qualcomm UFS host controllers, enabling
more flexible multi-gear scaling.

On certain Qualcomm platforms, the UFS clock frequency and gear speed
do not have a strict one-to-one mapping. To handle this, the first patch
introduces a device tree based configuration mechanism using the
"opp-level" property within the OPP table. This allows each supported
operating frequency to be explicitly associated with a specific HS gear
speed. When this property is absent, the driver gracefully falls back to
the existing default frequency-to-gear lookup table.

The second patch applies this configuration to the Hamoa platform,
assigning the appropriate HS gear levels (G1, G3, G5) to the
corresponding OPP frequency entries in the device tree.

The third patch applies this configuration to the Talos platform,
assigning the appropriate HS gear levels (G1, G1, G3) to the
corresponding OPP frequency entries in the device tree.

Changes in v3:
- Fix spurious variable declaration reshuffling in ufs_qcom_freq_to_gear_speed [Konrad]
- Fix s-o-b chain authorship: set commit author to Ziqi Chen [Bjorn]
- Link to v2: https://patch.msgid.link/20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com

Changes in V2:
- Retained Reviewed-by tag from Mani on hamoa.dtsi
- Drop __func__ from dev_err() [Mani]
- Fix variable declaration order to preserve Xmas order [Mani]
- Fix opp-level validation to check OPP_LEVEL_UNSET
  explicitly [sashiko-bot]
- Add Talos DT opp-level entries
- Link to v1: https://patch.msgid.link/20260829074355.946543-1-nitin.rawat@oss.qualcomm.com

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
Giri Prasad Goriparthi (2):
      arm64: dts: qcom: hamoa: Add opp-level for UFS gear speed
      arm64: dts: qcom: talos: Add opp-level for UFS gear speed

Ziqi Chen (1):
      scsi: ufs: ufs-qcom: Add specified gear support for multi gear scaling

 arch/arm64/boot/dts/qcom/hamoa.dtsi |  3 +++
 arch/arm64/boot/dts/qcom/talos.dtsi |  3 +++
 drivers/ufs/host/ufs-qcom.c         | 22 +++++++++++++++++++++-
 3 files changed, 27 insertions(+), 1 deletion(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6

Best regards,
--  
Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>

