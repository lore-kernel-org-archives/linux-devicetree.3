Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263061;
	b=RUakLavaFFm3hvHBZBJQKsyyUGUo94lsneg3wLMkZWG0/yTkhNPW4hXSeamMfxYLKGDC
	 SQ6COaHCW5amCfPR/OTuFSjfynU3wMAwc50dzsDQ3v+JrPVgKLCMS0JzKF8UnU8XfBge/
	 wCdStbTb7lwIStP6pZtMpXpp3XPl+LFrUzqqurGcIUxmjUZPkm2LvHrqJOJf64svIZLV0
	 RUh+C3mL6jT3YC/6upyaIjphxfxmUXyasNUFERhM77We+fOFS/KRlUzk66LqaDZOez7MR
	 wyY7QYLpH3l5QI5pj08xErZUV7/a8nYc6EcC4JEtaM9sK0pdFfpDhEWI3oXLPlJAPJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0pDHmEXYjgmORp1+CmHYXYzV8AsGOg+Rf77pUiwJPO4=;
	b=hU025pluF50YtFw8ChnDqZ3gxnXXEMRqfy39UvsZ5T4slvzNGBfNBXuIYxBznMwS8wdT
	 rVgm/HjAACDPYU0rBYZj6ncHj8zCeksC/1SpLesFwUhEFMxQQtRXxCNMKvWOM0P60wfYq
	 dp9tMnGMlJMylIlN83HOibAkNFpiXKEMGTNHiFCBVzLgCKMg8Sm/DwoyGBquctQ+CtnwE
	 nA5eI3wGSk3m8LT/cP5ZO5P6BOmJ2J4ckXjlCDQMlZws8tpmZpQHZc/J4mGGhLVjWes+/
	 smKeCld01XUP0GtECcBjNap6JIqICdJZE5VK+dEEUeZOO5UeSPeTmBB1wiimTQMXIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PoOgW8uM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hijq3dPa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04080606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04080606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PoOgW8uM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hijq3dPa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjqsa1411773
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:44:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0pDHmEXYjgmORp1+CmHYXY
	zV8AsGOg+Rf77pUiwJPO4=; b=PoOgW8uM9Jdw0uXeDF+DjTZRrxr414vWSS4vIg
	mtlN1MlNtXbUCDcnPNs2eQjP4mcqplRV+q5xFnZQ8K1V73V7GgYNdbdSSUPH+zDY
	13HYjJ5qHSzN0+V6NwZivSA/Vqgp1Z8IHUtDw8m+E01XJ4g5LqF6OzogrmCLmtTh
	p0KQYbPxPn1jVa0kLUiy+bqcp8Ev9XoyLxhLDeTJn9Bo91xyPXrvkrXP7zNOJDIN
	+VaBhFSdhJ0SulzOTJT59ZKYKubA2+e2fEAGGshC9RKVmWFGiMf1ZHih4Y3W4gVE
	5BkxpJkmtK/OvJZJgJWp1hP4fpiOQ0BJjWcgWl2aANjx8U/w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gs26q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:44:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536778a8137so61679681cf.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263059; x=1797867859; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0pDHmEXYjgmORp1+CmHYXYzV8AsGOg+Rf77pUiwJPO4=;
        b=Hijq3dPapScAiKtnvCbnQeuG/NXAlYX2SMifwMBjOzmLmcL7FVY12ThmxshPSOBQI1
         H4xrkFPTqHnCzvPViy9dRL5UbjQ+euiobWmJdpkOwVgPN+WVJZF3AwJ2AKihlhJdcowI
         Gl2I/uXYA11YHxnz0KY2MuF3x2fgRx1HcLlxsDqe/KQJI4MHU8YdVj2kFcwGwG5rleh8
         TvoPqUE4o39wKaA6udwyZlYKaEduqrvv8r6XYigVOkmKjLh0HyiN/QxH8OtJwkRcCwqe
         2xCfxDOdiguNdhPjVCZp4TgTK8PD1h+ruM27uiFEXVRSYjQF7/GhoagwuxujVHPtl8mA
         kpJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263059; x=1797867859;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0pDHmEXYjgmORp1+CmHYXYzV8AsGOg+Rf77pUiwJPO4=;
        b=byM3al6nbFWkZuBoCIQrXA4WK3MRP7yP/P/NNOv/S43IBA0fqH18zEy1pp2nK1Gn1C
         Rwad+LPsARhsURY+wVFvxW/DFPcLphpqTRL9Avf2qE0rxhfieBwQcvqhP+nan8Ymy/kp
         WIq2JWE7GSrGTvH6RBcADWEkUSW+JHC7/TwiVlTTYoLFbBPvly0yMJqrFtuZ28aDQAzB
         /UXLZRmLVWJ2PCIGbJHgWUnS/L49MOerMhtsSn4KopxqaItAn1Gd9/etdpzzNhKaQh1m
         kwvXAbLx3Xz8G+kYwaEGLME/jzWAPoiYUfwmmxuqhz7ZuOhJXcLjuMw8l7SMOyNUMSZC
         +/rw==
X-Forwarded-Encrypted: i=1; AL+hErH7H2sn6lowAsLlOgu/1mCz/1msR6pl+elz2tLRYeFw+18nUQCr+DJt7+IazU35PnKL3su8PkYLtZpC@vger.kernel.org
X-Gm-Message-State: APuU4Z806d6FwDuhqz/DYrOj5BINHfyKDPC4cHykoM1y9rIUzKkj0rdy
	hqT+DzfTAi+ylNmDaggEFMvF5SvZnqZtaLscchVohoDuMJV9eyOQJmtBnXFTWshLaiZ1ZVl48Q3
	cq7Ot7+2OEyUwf6XHU0XTiq9D+pZZh6aR9dZ1OQ58Qtx+HKCzCeocqZQQ2DGN4gZU
X-Gm-Gg: AZFdTZe9eutEpl3TAM6HKk6kj2FoksdtSEljUj8yPv4FWh2URnXQ/WM+JWq5HERTST4
	3myVN/H/bNHxsjy0R6BsWZmxaLsw2Qm3Q+YxwiiXiK8QbfEUHrerraJUv1TuNvaIegdBbTyUDPZ
	D16dRE/W6j5Nm8fsEVyTo2SCmS6kYiQWA4Bzi8mm59tPeBQF8UmJ6vrg/JRHNzAAdSiz3eeUTvX
	kIYAS5j56FbrSTn02lHG/CnNiT6GBBybQbI1R6IKeH2l6+skAzJhoegqEIr7hqjOoR5x2jSJ+H+
	MIXsVaRDoDQOnOKF7iUpKpYPsm8zJBSfJgS9UBcEwPb2Gg2yDISqKBPxvsXQttEEb1wf0uSUUf9
	fzEL3beUrF0nhuNeRlkaYurMoJK3w4H++/YLahymgI3JB3CAketm4bNH5Cyjji/K/FOeCUw39Yv
	nlTISEcFfKlN9D/OAnkDjOdFauK5CBe00+RdLMsn44wyyCJ/1ZNt0SWdUlGO7qjN4/JHszyPxMg
	A==
X-Received: by 2002:ac8:5f4d:0:b0:55f:e8fc:6fff with SMTP id d75a77b69052e-55fe8fc7228mr84452591cf.39.1797263059122;
        Mon, 14 Dec 2026 07:44:19 -0800 (PST)
X-Received: by 2002:ac8:5f4d:0:b0:55f:e8fc:6fff with SMTP id d75a77b69052e-55fe8fc7228mr84452181cf.39.1797263058670;
        Mon, 14 Dec 2026 07:44:18 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm7862175e9.1.2026.12.14.07.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:44:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/2] dt-bindings: phy: document the USB PHYs on Qualcomm
 Seca
Date: Mon, 14 Dec 2026 16:44:13 +0100
Message-Id: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAM0OIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eLU5ETd0uIk3YKMSl0TY3MTI5PUtETDNAsloJaCotS0zAqwcdG
 xtbUArvgfdl4AAAA=
X-Change-ID: 20261214-seca-usb-phy-437424efa1f8
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=836;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=E4iiB88QoAySIZTyMFAaoBfCGvlJin6iC6iasyffD6Y=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA7QFTVSgx3Oetf7VZKj0VLixPtq96LhFOPSx
 ZS3U+pPCsaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAO0AAKCRAFnS7L/zaE
 w/pwD/4ntOBDsuV81iwJeu2tyO1Eeah62eHwdpjmkH7xlhoJ+5jIZx1IYCoPZRtqfY4ROAmja4e
 dizQaHn59s2YztXOP7ZkBo0Xatzdjz5YE4I+Fo4l8AR3/WzQAmrityXqFyNPDfhd7mUMwBU8t5P
 Ow+d15idfugUpIQnexCrZELD4wl/KIEDgz/dr1aNGY4Hx/YpyG74d0awnlLuvfx3SGMhYjAf5TE
 eYhBScr/TndFY0AsGTHUorke3G9AqXiFl+kme63PSf12FjXxWASyfguDmGXkaBz7lrTTbmlVZEP
 unHfdPmj2G6J2rJoZ0OV80i+5O4+dzlmARKQNFZZYvVl6EbFtcuAOYFA7tPrFAEFi1XzHThQmHS
 jV+0wS9DT0mzn4RGc7yDt5cMOX93wri2LuJcSHL5AT6euxsmZoh+PKJW6c/IVKEvSdYORTQFHCL
 F+6TJN6/XPF1+vNtF/zanBbgEoazPBBx4DGzG2K2tvK2RcCoASy9+yCo8y6SBaAb13oqa4Z8/Bu
 LJTUCun1BK9sl9chkAicmZVKo4uF8o2ompkNcRPfLcMigB7x/vnEbW39i5qy78jcMBIegXQSjg8
 6IP4QpYEDvSzIQueIF1qpSMOxM5YqS4l0WjT1Glgck/DMDR6oqqNNpDMCh5SWG8jsQ21Pf6ofB4
 5bPloB72MXupL0g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX+VrbaTex9rz9
 1JpN6jX57rIhtXQbUnMR5lWQ8CHVtM32DWr87vLLSWBauKu2KD16huOwn0/3RgX5+ZJ5GM5abSH
 0U2A/2HTuZMEGJH9ODk0JAl9NrF5pKTR2wPZOz4rN8DPrlUEVdthUwzoOxdEqgGmwUa+XnaZs5+
 HNXag3Yz5cb63rld4tA3VYRikZtmXwqseVWEN4vYP2NqqUnATHW8DRrntLGC9nDzqyt5BSLlnEJ
 mXUzan6+WS1CPIddcxO9LwCtsOpRQKY8tyOQ2A9eRUbl/ApQ5CoVULJ7S14UoWvr83oBhrLdAGz
 a4nxChDv/mCDCeOVK3QR94Z52r8tD0R1/m/RsSDNNEKQqPFwyN4FjcWrVAUS1lXdlX9OsSvgmb4
 msw+EIBwpHWtZXrEl87munK5QdAFzfhEOw6mbX1HuOTMREQXuBTT8zbQIJRRhIXJq/zaIxWl1SA
 ia8tKxv+gB62kXo0lFw==
X-Proofpoint-GUID: Ejvvt8Pm5aOQiVcHXInkYZEOshigViiA
X-Proofpoint-ORIG-GUID: Ejvvt8Pm5aOQiVcHXInkYZEOshigViiA
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b200ed4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=EmnG9ksW2TcYSj2vAuMA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX/xkk1lqAwT1U
 QC5ykfNB3Y6uhBtmhSRsYIfY0T7ooMEX9HTnJzlnD0C0KXaf8Po1C9Fe5BJUkXQL0YQj6pJ6oXK
 C1Cqj+BYoSNObyJo8nhzhxlD96n1RPg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Document the QMP and eUSB2 PHYs on Qualcomm Seca.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (2):
      dt-bindings: phy: qcom,snps-eusb2-phy: document the Seca eUSB2 PHY
      dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp-phy: document the Seca QMP PHY

 .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml       | 4 ++++
 Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml       | 5 ++++-
 2 files changed, 8 insertions(+), 1 deletion(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-usb-phy-437424efa1f8

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

