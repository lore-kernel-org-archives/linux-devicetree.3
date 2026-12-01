Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155191;
	b=3TTRJqVEYd+OE/jLUnEtrkp297zcE6Ies6KjxYdi/j3lhUKJ+dYNK9dAnMHjrKbOGcru
	 cUjDbOKYnL+2kLcGsIPhQq3dUnqW5Q0gYxLaAt8o7/xRD53ymZlZMTuxHlZumZvVCSGXL
	 97l76vmwlo5zJBbSjYITCL6xr+9H9JknytvfND8t7huG4jxMROXLyaKKwtfolbxMuPkpM
	 fGxpmWRDibAvhT81l1IYZHHBag/Tx998apKLf9THCXgmHjhTwEJDYbmjzLO81mXdQQh1H
	 KYk8yNVmB4pHal6eHEVPFNKjlIHpzF3W0FK/aLJJp6ZI2p8x0+NNHaFNeAG63MzYJcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155191;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MyfWCuLtRgqWKmFUv6tVoOXIwpxvSyCWbZAdteRmOK0=;
	b=iFUxFcrwrlmVRDQIEtKXmahsYPwEHXf5vap3zUb1RqF4BrqmHfW2ElX4mNIYW2EF0mwr
	 LV+BtzVaAcarzVtt7w41o+OW1JxVIo/rQhxpdaKo03v/ykQd0O32wvEtNQlZQRyNviGUA
	 C6bnCzFzpRd4tWGigsINAkHOCMB1Vu/cM5yU8Z+9O0wEdQf0Mc5Pr1hscjBb34L0hI65c
	 OYH93q9C3c/pre5ZoI70o3m8powmJb3SZE9v+CrHCgokRfkeRQsBqTEX95BaUq/pzB9pj
	 ENlppJMPtRIpVauLUAThBpAq8mSv5Rrn19O27f0YcyIbFlBKg7bs7m4J+n5tEp+l/QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ul/1iFPU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HiSeVb+a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F2E606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 19:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ul/1iFPU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HiSeVb+a
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JfbGG1711680
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 19:59:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MyfWCuLtRgqWKmFUv6tVoOXIwpxvSyCWbZAdteRmOK0=; b=Ul/1iFPUi8AyNahK
	Ln/1Fk9QzO/kE8G9wjGqgr/uhZM1ZvqZ1WotQ40Q/0D7yEqKxFILN7TIgE/g8Jp5
	TosUyogmjZ3O2nAmvVi9rnXp2bpU00vD3gs06ckGZdRAsYr+ML89XttJFLX14ksj
	SetVjXz4TFFhq711o2kanMtuKC7ASEelrW7tDLSfLJA5u2M9MKIKNOBpmsetosOw
	vUO7P/bV8QsuB/YX7z9zUmFdMa3fYShTfjxbwrLR35Ci3qduJzk/FalkEgOBBxGH
	Zmvecn/0LMz3pXzd6uBhYUh9hvsHu6HBXCmTotbUkYISFEYu/VMWMRkgZoKgUH1b
	/RsBkQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m902df-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 19:59:50 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386ad819860so8243959eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 11:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155190; x=1796759990; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MyfWCuLtRgqWKmFUv6tVoOXIwpxvSyCWbZAdteRmOK0=;
        b=HiSeVb+aJWhjw0ow8Ecbykp9iL8etuzgrinrwn9xdLC6wQbMAi8UCNLjFgto5e0T/J
         O/k9696QGL6T/xo2Ulp19XMC6wBxausHg4nN1H13PSGA7xHSTJc63XUHT3dL4BHT4nZI
         +DphuATyAZbKgqstBNXMi+5e4HXtO4UmHLlaBJuiEAuLHfpNBZk6J48lUmcUYrsP8EqM
         bSOGjKOqTmmc3U/IWO4fQlZ1Yh8Si2nikJduwpLsjR3zbdzEZuOD/q3YFvKC0xLil2vx
         AAZyE+yM2X1FyKayzG9oYPxnEcltWwxWC4MgzYA6TJftBOCeXwTRxY3AUoF3E23vxuna
         cfEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155190; x=1796759990;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MyfWCuLtRgqWKmFUv6tVoOXIwpxvSyCWbZAdteRmOK0=;
        b=K39v8USBAleFPeWCMM51KqCrMxQGEEyC3vMLclSb9CvwTY2D3xpcgZMwObKpNGZe+5
         9/zPMh9ZJStXv58BqyO8qGBrek1Ic6aTVlozQirib4k7vBLFCOMt2PO9kUHd2HjmclgB
         2g0Ij087NvyswYEnJaDevqcPvNgTOHftOGhqSafoY4KRIyhGluOXvzJJ9pEJ+D7AAuWz
         IVjKFknpbMdhaE+3tKPirfBVE9Drro4bJVi9J5xoyqsrS6vARBbbN21w5cR+pC6ykKNF
         gsTXdK/FbOGDC7S8SfeEqbu9SJ6p5s2V7UNOl5LZLLg8KQnk5Y3nMe9Y7K0P7XOhVk5i
         qxcg==
X-Forwarded-Encrypted: i=1; AL+hErFnIhXKhvvv5fFAFeKbGR6Rb0DrhD4GKzWP79TVIguEDIKFryg1qwic0OnFsRfM6blKOkwSe6q22t+j@vger.kernel.org
X-Gm-Message-State: APuU4Z/5xJaTdlms3k6VCp+ISCAG11S7oAaKwdQtDeDIN9Bo/2gmGKES
	A2CNbbLdL2iGAJJYnoSWNBL4N0G5Hn+zz7d99bGYa7VF6M/Bkzm2s8HiK8ykvINfvHRbDxmG5Z6
	yj7Y3KEYbQtxjcLEahkst0qWtxfAIwmMUq1/xJEGNGHSEyaC3CFk5EF/sociHmKr+
X-Gm-Gg: AZFdTZceKydIz9bNgSBUbLtXvO8owkce83eS5bl9LgMdBrwzP3XhYWzVENcdNSo31Gt
	sshlDJqmRwPPbSgaaS4+HCJRKdpIX6a1PyDGfxUNoawsoBakErdoDfJF8CgK9N//jG8B7/vnPbl
	spP9ENHFQY1kT2wIwvTlxXC24rxWVQ6PVFk49T/EfVlMjzDo0i5PYONKhzQtVjhetwD4ixBy1FJ
	ECUfEDYCmF6Lx6pXnj2dyffRp2wYqEIKZm3oGWSHmdbc5DxiECjvoeEenRfAfzvQkh7iTL/SAur
	YL8DG+mkqXy7SYDgspiVkkl2lA+PBPWF3SCCFev7TI2wryiNKKZxo7O88VHqcq4BAUdXJRbzacg
	WuXQGcZmWd1SlZH0Iv8uUUxejbDOQtVDTm3phwKO4MsjpRRpwdDy4Dm162XzcfUWiRxF+Wlopv6
	zouY8=
X-Received: by 2002:a05:693c:87d3:20b0:382:8358:9e03 with SMTP id 5a478bee46e88-3856ef457c4mr41003597eec.17.1796155189477;
        Tue, 01 Dec 2026 11:59:49 -0800 (PST)
X-Received: by 2002:a05:693c:87d3:20b0:382:8358:9e03 with SMTP id 5a478bee46e88-3856ef457c4mr41003575eec.17.1796155188928;
        Tue, 01 Dec 2026 11:59:48 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:48 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 01:29:12 +0530
Subject: [PATCH v2 2/5] phy: qcom: sgmii-eth: rename QMP v5 initialization
 functions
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
Message-Id: <20261202-nord_ethernet_serdes-v2-2-95bb41a719c7@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
In-Reply-To: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=2103;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=s1Md/hs09KvlOqZ+oJrsA+w+yMpd7Ev94i3yw7llyWI=;
 b=OJwLQHfOLWkx9rXjRS5AMGAMKhjO0VqNuQ/5kmg1QarY7UziIEXVi1oE+Yc8alA3zS7TluhVg
 VxTr2vrpq0TDE6KYP7iN7Yz516oR/6POfWQEZGn8TXBTljfCdgc+Gm/
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX3dk7wypFdLEX
 QjWlKtVBx0vWgvs+auHZccZVq9mfumue8yKAkC0c1t/8shOsDykIVrZiE5PEWZD2CILcRzPBFT8
 DpJwDk+tf6LerxB4fCBim9PjObWfnImJXZIM5fD1JKk0uTPoaNxxvCDSGfM3R+aNoZzFLxM0Roy
 MYpP8UqXTW9qfsXWtrFN8FZ4TMqS2m8hSmoELVAconf5EX+SaHH6UUF+mnvvamS78k5eKQpy4jC
 Swiud2Z76a9/vbxBQ1m8WxVdLXJSZsFYcADpk0n64U1ofTEgYeIgDpIp8u5vhlQHqtrWsmhDN9E
 pZYR01HT0L0jNPZdKCOznTNfeOXRNO5tRhbG+tom7+hTbXEVL4qfRg0GZok0xyxXKDRv7OugcGf
 CEQJMLmW9+o3+wBF/cvJhR9KpoiL9lV/bVn98Jsh+gtRQ8cYzopYsKCG/wrUCCxPvRW3B8bI5Ka
 dvbZ7Qbtvyl4M8DCOWA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0f2736 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=zZWccB1oIlK9ZdiQghMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXyAAU+dPCh6gB
 olUhFpn7rq+36SJ0gx/3MVIKW/vTDUbUpQyqTJiB7JIDQR9ycoRhVPMz4NcWElP4dLHq93X2H+M
 05m8dVmFPuonb3FyEBgTIHA8dCf9tig=
X-Proofpoint-ORIG-GUID: NAPEgxwIIc4G51WG1t3_Y_JouwKC79Jb
X-Proofpoint-GUID: NAPEgxwIIc4G51WG1t3_Y_JouwKC79Jb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010079

The existing 1G and 2.5G initialization sequences program QMP v5 registers.
Add the v5 generation to their names before introducing the QMP v7
sequence. Update their call sites without changing register programming
or mode selection.

No functional change intended. This is purely a cosmetic change to
prepare for the addition of v7 initialization functions.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 04fc3e80b496..196e9f057387 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -41,7 +41,7 @@ struct qcom_dwmac_sgmii_phy_data {
 	phy_interface_t interface;
 };
 
-static void qcom_dwmac_sgmii_phy_init_1g(struct regmap *regmap)
+static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
@@ -129,7 +129,7 @@ static void qcom_dwmac_sgmii_phy_init_1g(struct regmap *regmap)
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
 }
 
-static void qcom_dwmac_sgmii_phy_init_2p5g(struct regmap *regmap)
+static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
@@ -236,11 +236,11 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 	case PHY_INTERFACE_MODE_SGMII:
 	case PHY_INTERFACE_MODE_1000BASEX:
 		/* 1.25Gbps mode */
-		qcom_dwmac_sgmii_phy_init_1g(data->regmap);
+		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
 		break;
 	case PHY_INTERFACE_MODE_2500BASEX:
 		/* 3.125Gbps mode */
-		qcom_dwmac_sgmii_phy_init_2p5g(data->regmap);
+		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
 		break;
 	default:
 		return -EINVAL;

-- 
2.34.1

