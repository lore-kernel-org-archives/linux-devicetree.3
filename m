Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354908;
	b=iYK41i8djJZ4pzs98QRl8ood0FPQE8PnV7SN8Pj+gmzXtP3AVzs9HNOLu7qLOf7fW8wC
	 byWoyWhSrbtzCPiD4Txqw6WJU60pL6l3Nz49f4Me+jV8YEHXc0YclR1K4ndKyJ9VcOZ5d
	 ZeYmxxQN4aBBGODaMIegcvFkIvlbaXhmsTCyhFPa0OFV9zD+iEYkcyDF3kZd+mTLHUWbg
	 sWGxZBUOa2iZqiiUUMICbRJqq6GXhHcA/NMz6FZX/7HPyowdJjTuYbhuWXbrFBy5tcaIs
	 BaceXbkggiwfNp1lArkT7B25OQDaY5b3YgFhTVs9uPSPLmQ6PuYM0RPkK6r3sAWP6kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SVQSylO4eJjdBE2LsWPdKC0PK7z3KWgbreKOrvlCXsw=;
	b=sVu5/5ikKnEVvFCMuENutK8NVXBgrz7CPBJn/rtKAe8CuoJto9b8zY+4oCxiGO8RyyHS
	 SiY4NXi7PfKNVEKUMewrFqiAbOPGu3qMad1fxTcWhcZnqgZFflXXu+oa5GFP3nIstH1HK
	 OtwZKYuMNg44IAuwZy5fl5vOEiRgS/19i17qPmKJJujxMJq9A7LVa8R53yd1C6eNouhgJ
	 UlnXPI07egnVhIRblqpDNQ9bDOT3BufQCTbTvL9UKR4sGGbDc+BaXYXorcVU/n+mXPaju
	 37OvNmBkCvugMr+LjwaqtqeSZ5zT504NDopcGwXLY/amJl2O9Ah4BLe+aEPQQAg6FFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E8P2eMW5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCgR08PC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB5E606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E8P2eMW5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCgR08PC
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwope1802387
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVQSylO4eJjdBE2LsWPdKC0PK7z3KWgbreKOrvlCXsw=; b=E8P2eMW5UXNxxwoe
	JDL093mR6H3/x6my7jhtiezW/P4jgA6MIStC8pu5RFn94kwFCuaDF6w86SvHvOdW
	Q7sKxf7dGGnAT0f7kKzFGLhTGn7gTs9hnxAHJfVX5IicMJ2eu443z1JMPiQPgfCS
	5H4K5CDsNthuwNLHa436R9iLPpCaqJ3B7FdDv/jNaMaGBqJYfgSekaawnFKrahJQ
	PHO5FtFP4Wbnk8fDv/mFbgu1FGxg1v1RA07AAI3a1vt24/S6qXTDSO+NKtSzNmL/
	UnlNadSti9HEp3OuVL9lg58SQD2sgWijebT1LOkGnd2OUe+qoBydBJGvy/7QVVnW
	yzvMaw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40p6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:06 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ef6a9f18so689834137.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354906; x=1797959706; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVQSylO4eJjdBE2LsWPdKC0PK7z3KWgbreKOrvlCXsw=;
        b=NCgR08PCmKs4zcIJi2enGofcK3EFkENDiPrmjTyyvnz1NdCfLCiEJsiFFu7rm/Ghdf
         t0KBrqOOK8Ok9iPG65cxK1VG92K2t+dHtQ3ty5ZVUcgulYoHZV1xZb8nerPwk4I0XY/4
         +t+YnQSHcKn5CiShXQMqTmX2FOTK3OfA6fzs4mL4atDMv6h7liDUb/HZkVwNf+6F+Yf6
         MyktztqXgbi0zYeslg7jltXvJgfNaVRqRLTC6VKuSNFqTIFCnfw2VfAbiiBLVCZe41jH
         oWRUbbmd/Blhqr473vrEBFMogdekG1wO4wmPYnW5x6xoL/oPu3DCO/XMoe9MaVLDN0XC
         qKSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354906; x=1797959706;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVQSylO4eJjdBE2LsWPdKC0PK7z3KWgbreKOrvlCXsw=;
        b=zccnn5VjZ0vPiRIerAnO48ufG/Mef1qNLeWym2gfdH9TJKr/xF0u0JHVIfDqgptZ+B
         Fz/STjcbRG1r5mtWFxJN2bw+adoAFlG5jxlTyhUi9DpF8RPQD+r+gG60sc8YtXmWYS21
         1/dRPUWyiq6xc9iNNsD7NhO7aMJ44/ZfUCnbxXgeemL0SaSZoJQqR/MV9pByZxJfLW19
         ZlKQhshxnEmXCHmimm/P7jTJNHQ3aWvIrYc/NQyKUq9mhy9EB0IA03XQlWrJzOBnnLV7
         0kswews8XiKiHveP/8PnDXxsECV+AKemgFQy299tbXKuR78OrqAZj0zr5F/U9jgdn1yS
         JgvQ==
X-Forwarded-Encrypted: i=1; AL+hErEMw3VEC3Pbj6keM+RVFyBcbmTMR0qFa10fFkIbK1Xj+j8OPE6koWAQiqMSG2QcpAwOTMymiu1XRRZv@vger.kernel.org
X-Gm-Message-State: AB4q+uFO0+a1du0iSC1umIxkahDzQIMHEVyepQn9Sk31UwB6i39hRX1n
	CMRVfaoVZ9coLVdjgcrS0y+UoNK7KV5C6DS/GEPVBfv43UEPkQQll1Hbm+3b9rBE7NwnPVG++OD
	XQRMgaEN0/0HW0BCtN7rY8hvuFzu8GacE5KhBhYSJr3dmwa6SUX1kt6rPpRyCWpYs
X-Gm-Gg: AZFdTZdD6bCleR2LJdjuMsRCtQeSoilojnq3VX6t6fLrfnHzugsXKJnb889LRoo3r+F
	m7Qlx9/YpZOzlATd0pUSDO3HzgxAEO8ZSFunT9Fr97krvvOyMQwCvS7fm1rTTiYP9fWWuMPd0lz
	Js9IxoTey8wlWaICRxXUQW5RXWu9sb6746O8rvO4+eM7RGaYrSw0zELme6AIIOfDEzfv9HST+Bg
	fs+ZdcgKJ5iIHXInCIYJuuzLK2WgvG4z1W5MqshBOzl+C4d0fm4nGsQ3AW/wGx59uv3C88TXrlx
	HI59vJYsFtUPgqhQFQWBP4J5cWB9DEI50uFP/ob0D8G1xnVwtBBUKzOA8KBCP6mOhN25uSMr9fP
	HkEltdd0bBVKk9x4j6SNS/QGj/neaCkF8I4BD7dGRYuV0EnXd73FZbmUViAk3AQiJxF7MH+IzFq
	bYRlYuW3hTfSXXcHf3lXhNH1gnIjbR2O8dJG/V/68sLdzsTi9W7GfRn+edNVNiJJsMCl3u7rXW
X-Received: by 2002:a05:6102:f9b:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7dbd01e0bc0mr94446137.16.1797354905900;
        Tue, 15 Dec 2026 09:15:05 -0800 (PST)
X-Received: by 2002:a05:6102:f9b:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7dbd01e0bc0mr94432137.16.1797354905498;
        Tue, 15 Dec 2026 09:15:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:45 +0200
Subject: [PATCH v2 07/14] phy: qcom-ipq806x-usb: disable the clocks if SS
 PHY init fails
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
Message-Id: <20261215-msm8974-usb3-v2-7-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xqwui3Hv+0q9C+pICixwNPVjO+uc9vSK7GIr5Kr8iWg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWGdU94GKTZOtVluIxyg7YAUHDR9dqpOord7
 sEvvyh8xK+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hgAKCRCLPIo+Aiko
 1VFUB/987JYqHAlaC+MAcheIA8PKAZuckMGRESZiKYhyU2u2bF8rDW2q5wcurrsGxB7eTl5Ugr0
 Lwdk9ewmEke6wK1X9kHFOdlJ23f5dqtabUs5ZNeIrFqLKHALfz6v4N+9QI8iKV4u5jxTc9p5pIf
 B3UxqsZ7pj8x1kVa7a+EIcTDnJA9od+A8yVGgLToEHNOKGz5rB5528mT6c+5me7Go5qSs4jIWBh
 y3r11TVZRr36o5jE0k32LbJvlRAdSvC939kvFNlUOuDq6llpXl0pE0jH3ivv8NKfCNrxsHiK1M+
 /cD9lxnXM5vlG6svULsMsnsKYkpvVriT06aOEbVV7R6bj4gF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21759b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=7cdd_q9q9pyEBlx4mZsA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: oqTQKS-lrnfKHjnk4JCG_uvcJIUfp2sv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX54FSW/YGB57x
 m2ZRrmNo5fIEUS8/16pMmH8CCjSSL6eW0tj4gyNUiJRmcfZE6wroqtpBrQ/qd7ulU6FAcq6lfg2
 4CayrGlRm9qa9LiHBXz5qhWJHL49MiMLQln+UlLSxMSBzwPwh51dsXZJN0FuiK6mbH9MF5E/ftJ
 OWs8TB1yhf7nVPUkLxlDLl4V90fTs7pdo0Btaev0BqHf3XbOe4l/cYvJs7lwzTTjY/AIvYP8SZu
 ldhwVyAE+CkPSIkk919yTX0zEviUyL6VIk7YKEApblHuUvbUb9fXOtOs2DsmWTmPKZbzNnWtMFD
 PElkMa1fo7kPgYIiznKjL3aBUyz2HYYJt4zZtg42Noo0n6EAjEB9C4tdW6PWVdD3cuvXl1SdLV3
 /WxJsECVH+TRGoKtWu1U9cYg/E/9+S4+CPFWK2ogAL3Ktk7qx2XfekJxz89O08JNGnyXIRYJ/Z2
 otJXhd9Aht4pt00zbzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX197wTIFQPnvz
 KulVinpnnPYvyQqsRdT442DUEzSnP7i7FXbemWfaLNFFGRmgot4VAk4hb0qw39sm3SFDNaU1ISS
 vmpzDduC88f22YP8U2ioEU7sNdaYlio=
X-Proofpoint-ORIG-GUID: oqTQKS-lrnfKHjnk4JCG_uvcJIUfp2sv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068

When accessing the SS PHY control registers times out, the SS PHY init
returns the error with the reference and XO clocks still enabled. The
PHY core does not call phy_exit() after a failed phy_init(), so the
clocks are never disabled again.

Disable both clocks on the error path.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index ede53e1de00b..e90a1383d435 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -422,7 +422,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);
 
+	return 0;
+
 err_phy_trans:
+	clk_disable_unprepare(phy_dwc3->ref_clk);
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+
 	return ret;
 }
 

-- 
2.47.3

