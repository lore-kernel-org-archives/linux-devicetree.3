Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522775;
	b=r4bBFN9jLdCwFqFyw3alJQw460P/yldoLuNE3/l9t//ZXrsnU6XvPNKIqe3bcerMr+97
	 9mzeykwbns0+I9ZBDJQUeh1nEnvU1SX+rNnwxP1jSE9isUmyOKPdta4OUzZIbginUmZlY
	 LtPbVGm5Ud6ueLlY36hbQkMOVM2MsaL+ONijnWlk/+rSWu6tPrtJ5M2LZcSj7I6eWFiFH
	 UEYiZV+Zr95CdWL7kwnxV2F7/anOjJqEhGBVnK4WvcrrTVWz6Vgdock1LMQwjv8K6K+1y
	 wsvl3VCp/Poe8+edKneO2rjkC8jUtwQvoVaUB+B6U/EvQzJw0pO8Gugi8VtAWxxVlXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3kDmJRvt3l/MqYzQz27yMUHxzVcysJVDMHFxucFH+A4=;
	b=4rJNIT3UvQTYZWgzQ2ciLR4+85C7/9l25ZOEOBaYlg//cMuWxxMDyZzddBH1g16Yxvri
	 lMHpepbs3q1knjntvsnxWYD7odutl47wx27CVb2Mpsbav1JlhqSmOwOMXKyfXrxBagms3
	 u/tsWHaZYttDN2NHHlMd+8zSD8YqzUyNtSs9E4blgvOowOaDMkh80zRlLZMazEC6Y4156
	 u8klQSMFdDghrvmBtRv2gGtyFNaBELns1gu1BUIVFi+/Dv2auQdnUUdRNWPiPOFERYIFi
	 9dez+23hfyfP6MUswY/XPGJ5/NUiTGgNHFtri1s6fuNAxMLpeX46K3YoGugaI8y4ZuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j360fusW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WG/tAjJ3";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A914606A6AF
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A914606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j360fusW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WG/tAjJ3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcaNj1021861
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:52:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3kDmJRvt3l/MqYzQz27yMUHxzVcysJVDMHFxucFH+A4=; b=j360fusWB70PLakd
	lL9gCSHrd4nsi64ndlvW65u/F4sdePOQPjm1nc9v+Axc/m34AjDIUJXvBUjPRWAi
	4kJJT4Dt4BG/MSxvjuhFs/2b/2id3Cvo+0dvZr7EZhE0ufhcifGvfedQsADnY/dF
	Fxq7caB4g5zbgFmzi/4AyydkUgonbHBHnqvDZYjjP+96yEIHHGVpLSBwfaXbLxg+
	8r+gYSpbx9t28JVwiXkJOompXE/HZ9yBgLPgDy0F0RH4Nh/ivsANDw94fMZtQCW+
	XsF2mdLUQM17xlX4+xRXeFFh4uBvb7y9OGGVBZrabn1F1vN1eyJbExDES96bEA58
	/SI9zA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2syc0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:52:53 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a18d4e2bcdso503696241.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797522773; x=1798127573; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3kDmJRvt3l/MqYzQz27yMUHxzVcysJVDMHFxucFH+A4=;
        b=WG/tAjJ3HPw0zLNzIJuyGdYxO6G9w0PmBGW/KDG+Wd0/8vfqE6ULFnogvle9cUw9gc
         eH9UwjZxJarP7651hLnnZOmbW0oC+MPSmPIL5sqrRpuZU8eDS+M3jJTgFFmEMlFxw+LD
         F2ot0V96UptdGTHeoj+4xhTQ+7QNYu8aD/CKHcvmfqek2xm+yNF+UhPkmtS/0QbBTG3f
         TnU3Bdl/9jbDc4rQl2CVBGgpZwKgztRZajYGMjsOwXoKWMzs2lhKNDS8OuCbHioaQIBr
         btljUV2HwxXQ5TtQaigCg1cFc0sa7lGcqsFt5E3d3/LJVBQMfQFb0Na3n9/BRiuX1K73
         C53g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522773; x=1798127573;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kDmJRvt3l/MqYzQz27yMUHxzVcysJVDMHFxucFH+A4=;
        b=U/0fGk6JG91FDBcxLribxs9p8Y3/SP1HrIYTNL76Y0JqXEiwys80WR5NBaZVkpInSM
         J6XEUnbVSNMoQCQeiKdvaPkIGrEpJmzWexq3AHXslVFxz2rnOhBwrVLFMPB4C52PFnwF
         DAuE255bHiqCIjxThq3EwEfTwf6UogVZ7cp0CobPpmfDepEc76WwZad8sbNb1qFvfo+z
         bqpsxpHTU7Q5gwQgU96hcVoxJg04H9hzohsWGsIA4JHTP/TK4sJWmnrLqnveEGaTalZm
         1z0Wd5axkIVAcfhj9G5zoLqHty9Jrgr7fpb5CwPw1rrZEwiRzBYsm907rkUjOfl92QBO
         vbkw==
X-Forwarded-Encrypted: i=1; AL+hErFRJO1QxtTGB3rUmbv/4vm5C9YViXnFlkKuuX9HSRlw+4V0NHBAGahOOKwKQvANn+kgCynB8pFY54ym@vger.kernel.org
X-Gm-Message-State: AB4q+uFL8gf0dZhaeqEs7CDyX++KcQPO8NICsvi4/3lfxf5c8QkaBrrU
	+QqiQ4evGLisrrASYeal40DWvfnjacRNuz7jKmXeNQAyVLOQAHmEo5dKzt9J5vb6vDdHv1/YO2n
	lQutWyaa72j0a0RPfdjpJ1jqqIyPRz4XRY+ABcBpEUwg6PjAnkflBVYcY7kppzhiZ
X-Gm-Gg: AZFdTZeOp5/wAxDlu6m2HVbEO2NS6eqD79eXssMTSyX/PxD3EyJNCrRH7nbu9rL/e1J
	D0+FhgjdRnpjEVjXuVl21fmiBvGrItm3+mPlkzZifxFCRjUyvt2hgwdM/MUarEWjXLGiy5eLGLE
	PdxZg108RU04H7987LpjbtngZ3mGuViNOw4QJZpS4obQurPRC/kFJp37EUdS2CWT2/HY+vRCFXF
	5bAj2PpsDU9Z9Ctadrs8fKW1BmWKdKFddJzzx4hRXpqXE2BbLMSENyHuvVkx9Fxz8D9mHJH3OpT
	NtxKHxuRwwUD42B+j/z0e57q0pXt1U829foH0ojMbgPIzQWEqy+5+UemPZq9F/O3SzoL3z0OQxA
	gCHyOivGn3rdNlomgqu4IzQZm3Ov7KmmTbz24NiiK3jmzvCru+x9+x52a2xvpMYoEhIUBJQckEO
	epLPg38wNpEUH0Z1KqknhqZM7g13khHM020RPa+s3v/lFLpVNLkC7ab5aw1SotgmLj3TaS/FC3V
	Q==
X-Received: by 2002:a05:6102:3c91:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7dd6c35a9d4mr1116542137.25.1797522773295;
        Thu, 17 Dec 2026 07:52:53 -0800 (PST)
X-Received: by 2002:a05:6102:3c91:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7dd6c35a9d4mr1116527137.25.1797522772860;
        Thu, 17 Dec 2026 07:52:52 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16432468f8f.44.2026.12.17.07.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:51 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:43 +0100
Subject: [PATCH v2 3/5] clk: qcom: gcc-nord: add support for the Seca GCC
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
Message-Id: <20261217-seca-gcc-segcc-v2-3-09f0e80870ed@oss.qualcomm.com>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
In-Reply-To: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5279;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QMZD1ijR+z6w8gqKXPRIMeP9/85t602MKcqLKDtqKGY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAVLGkbdDf0zxrg8UIC0ooj9GxoDkvcS1i2cA
 jupaDpM+HiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQFSwAKCRAFnS7L/zaE
 w9IjD/9Is4l1iUvypBAUnlM2eJCb/5Lg62HiZQfsGYS/QKBpJYlGaq+FHsKVO0HIelNZ0nmR117
 rD9MF+dcjI7feSLbppao2XlJDoY/11QZIaiTJxykXOkl7LClTuGWjr3AUmfhS0aF1lQ/WkxkT2/
 SNV+Su1M+LyJLGnty7SpwgemYmp6Dkx5ZNwvzoj5HHuucu2j7GbZc74/Uyc9lXmroCfVr19YNv8
 DRP8/MVZs4w7zSRT4l0MO7u9CMRDbhMBNz805Xlp2V+xIKyVbRM4n1yFRloQy/Agmtdsp583Hae
 HJzT5GkXDOSu+zFKlUdxLkJzZppV9aKT2/nidJQzkbwBbM8qyp+Hj7g/q8S+0miRdmNl8ejeW+Y
 xHVlOLAfGd7r+UjT7AWRxREjGy9e+ZRCLQtnrSj2PKcCBF4Y73xO+QR5NSJW6wC2qu0hWXS93wL
 yLXMwGYgJjl9OqycOu2ZZDTZhl5QnKd+B8cgbJakfb93hEYKVwfWQUKFVGcbKt7ILivHt/AxgeY
 +bV9PvQXQ6gKq9LMVUnxlcFRjbH3M6PdH71Jn1KsQSylXxTwodeY6rGcQNkBHPakqHcooLP6r2v
 /faLOvI8pBwCefZrh0+CeRYtW9hnDXQbpKL1Mv2p4YFzUwSRz/SJdVhOB5qDdHm65U189mAXk7/
 osUB5a/FNnpxQIQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: Djx_R6CKWprOwQBVb6AZh6wliBJgijuV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfXzI8Eun6S3rab
 GRETeO2MzEQRp4KBhuHGimxD87B/6eybjmnyY0P6rmsJFNbjWoTobdiyxWFJQEUINS5JEpBzD8D
 gMbj6dwjYKzc/pVYjaQETdCuPeUqOYw=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b240555 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=yykANiUxh_fMfh7uLcIA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX95luwjVTIRmj
 spOXDs4WnVurn8Ec90R78c3ViS5eIQ3DvvzUSI5Pgzef2qguWiWDkAGJpmB1Y/AxvDoIYRQEB2I
 7qsSnAWwW63jOZ5m9Ld2VHvBMDnyDlIv7FIs/pezKbHPmzN7BqNjNZ7kCqXlml0GAFOXNWpdAOe
 wUFl5KymiHOZ7styjbY9zLGmn3oYjB+jn8bbOwsx1nM1jMUnw4kTa+uADxr+K3NKj/b69UhIpv6
 nrtQN50FIAzcqOoZAjBqZw7rjma8qdXmFQe3/xRxUGGbvVVdVhHdJU/w67CYcBPhjJlkxFMelJM
 4EOay/MZg6UXO31ImcVNyaWsWq6VqC1hUYiVkXrk41izK+qBfywtK1j24rd2eNNRQo7WTvZHdp9
 p33MyAipBay+u8IFT9ZhG96fbfhj3TEKJZd+9m6RW99xtIjNRX5Jq0xKYUAqz6GPQRPiPr85lzQ
 8A/UGvG9SeDjRWUoT5w==
X-Proofpoint-GUID: Djx_R6CKWprOwQBVb6AZh6wliBJgijuV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170063

The main GCC on the Qualcomm Seca SoC is compatible with the Nord one,
except that the QUPv3 wrapper 3 is not part of it (it lives in the NW GCC
on Seca) and that the PCIe link AHB and XO branches are at different
offsets.

Add a Seca descriptor which drops the QUPv3 wrapper 3 clocks and reset,
and uses the right offsets for the critical PCIe link clocks.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-nord.c | 87 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 85 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/gcc-nord.c b/drivers/clk/qcom/gcc-nord.c
index 66080f653f96e..38c8c60c65d24 100644
--- a/drivers/clk/qcom/gcc-nord.c
+++ b/drivers/clk/qcom/gcc-nord.c
@@ -5,6 +5,7 @@
 
 #include <linux/clk-provider.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 
@@ -1807,6 +1808,40 @@ static const struct qcom_reset_map gcc_nord_resets[] = {
 	[GCC_TCSR_PCIE_BCR] = { 0xb901c },
 };
 
+static const struct qcom_reset_map gcc_seca_resets[] = {
+	[GCC_PCIE_A_BCR] = { 0x49000 },
+	[GCC_PCIE_A_LINK_DOWN_BCR] = { 0xb9000 },
+	[GCC_PCIE_A_NOCSR_COM_PHY_BCR] = { 0xb900c },
+	[GCC_PCIE_A_PHY_BCR] = { 0x4d000 },
+	[GCC_PCIE_A_PHY_CFG_AHB_BCR] = { 0xb9014 },
+	[GCC_PCIE_A_PHY_COM_BCR] = { 0xb9018 },
+	[GCC_PCIE_A_PHY_NOCSR_COM_PHY_BCR] = { 0xb9010 },
+	[GCC_PCIE_B_BCR] = { 0x4a000 },
+	[GCC_PCIE_B_LINK_DOWN_BCR] = { 0xba000 },
+	[GCC_PCIE_B_NOCSR_COM_PHY_BCR] = { 0xba008 },
+	[GCC_PCIE_B_PHY_BCR] = { 0x4e000 },
+	[GCC_PCIE_B_PHY_CFG_AHB_BCR] = { 0xba010 },
+	[GCC_PCIE_B_PHY_COM_BCR] = { 0xba014 },
+	[GCC_PCIE_B_PHY_NOCSR_COM_PHY_BCR] = { 0xba00c },
+	[GCC_PCIE_C_BCR] = { 0x4b000 },
+	[GCC_PCIE_C_LINK_DOWN_BCR] = { 0xbb07c },
+	[GCC_PCIE_C_NOCSR_COM_PHY_BCR] = { 0xbb084 },
+	[GCC_PCIE_C_PHY_BCR] = { 0x4f000 },
+	[GCC_PCIE_C_PHY_CFG_AHB_BCR] = { 0xbb08c },
+	[GCC_PCIE_C_PHY_COM_BCR] = { 0xbb090 },
+	[GCC_PCIE_C_PHY_NOCSR_COM_PHY_BCR] = { 0xbb088 },
+	[GCC_PCIE_D_BCR] = { 0x4c000 },
+	[GCC_PCIE_D_LINK_DOWN_BCR] = { 0xbc000 },
+	[GCC_PCIE_D_NOCSR_COM_PHY_BCR] = { 0xbc008 },
+	[GCC_PCIE_D_PHY_BCR] = { 0x50000 },
+	[GCC_PCIE_D_PHY_CFG_AHB_BCR] = { 0xbc010 },
+	[GCC_PCIE_D_PHY_COM_BCR] = { 0xbc014 },
+	[GCC_PCIE_D_PHY_NOCSR_COM_PHY_BCR] = { 0xbc00c },
+	[GCC_PCIE_NOC_BCR] = { 0x52000 },
+	[GCC_PDM_BCR] = { 0x1a000 },
+	[GCC_TCSR_PCIE_BCR] = { 0xb901c },
+};
+
 static const struct clk_rcg_dfs_data gcc_nord_dfs_clocks[] = {
 	DEFINE_RCG_DFS(gcc_qupv3_wrap3_qspi_ref_clk_src),
 };
@@ -1824,6 +1859,11 @@ static const u32 gcc_nord_critical_cbcrs[] = {
 	0x52468, /* GCC_PCIE_LINK_XO_CLK */
 };
 
+static const u32 gcc_seca_critical_cbcrs[] = {
+	0x52488, /* GCC_PCIE_LINK_AHB_CLK */
+	0x5248c, /* GCC_PCIE_LINK_XO_CLK */
+};
+
 static void clk_nord_regs_configure(struct device *dev, struct regmap *regmap)
 {
 	qcom_branch_set_force_mem_core(regmap, gcc_pcie_a_pipe_clk, true);
@@ -1844,6 +1884,12 @@ static const struct qcom_cc_driver_data gcc_nord_driver_data = {
 	.clk_regs_configure = clk_nord_regs_configure,
 };
 
+static const struct qcom_cc_driver_data gcc_seca_driver_data = {
+	.clk_cbcrs = gcc_seca_critical_cbcrs,
+	.num_clk_cbcrs = ARRAY_SIZE(gcc_seca_critical_cbcrs),
+	.clk_regs_configure = clk_nord_regs_configure,
+};
+
 static const struct qcom_cc_desc gcc_nord_desc = {
 	.config = &gcc_nord_regmap_config,
 	.clks = gcc_nord_clocks,
@@ -1856,15 +1902,52 @@ static const struct qcom_cc_desc gcc_nord_desc = {
 	.driver_data = &gcc_nord_driver_data,
 };
 
+/*
+ * The Seca GCC is the same as the Nord one, except that it has no QUPv3
+ * wrapper 3 (it lives in the NW GCC on Seca) and that the PCIe link clocks
+ * are at different offsets.
+ */
+static const struct qcom_cc_desc gcc_seca_desc = {
+	.config = &gcc_nord_regmap_config,
+	.clks = gcc_nord_clocks,
+	.num_clks = ARRAY_SIZE(gcc_nord_clocks),
+	.resets = gcc_seca_resets,
+	.num_resets = ARRAY_SIZE(gcc_seca_resets),
+	.gdscs = gcc_nord_gdscs,
+	.num_gdscs = ARRAY_SIZE(gcc_nord_gdscs),
+	.use_rpm = true,
+	.driver_data = &gcc_seca_driver_data,
+};
+
+static const unsigned int gcc_seca_absent_clocks[] = {
+	GCC_QUPV3_WRAP3_CORE_2X_CLK,
+	GCC_QUPV3_WRAP3_CORE_CLK,
+	GCC_QUPV3_WRAP3_M_CLK,
+	GCC_QUPV3_WRAP3_QSPI_REF_CLK,
+	GCC_QUPV3_WRAP3_QSPI_REF_CLK_SRC,
+	GCC_QUPV3_WRAP3_S0_CLK,
+	GCC_QUPV3_WRAP3_S0_CLK_SRC,
+	GCC_QUPV3_WRAP3_S_AHB_CLK,
+};
+
 static const struct of_device_id gcc_nord_match_table[] = {
-	{ .compatible = "qcom,nord-gcc" },
+	{ .compatible = "qcom,nord-gcc", .data = &gcc_nord_desc },
+	{ .compatible = "qcom,seca-gcc", .data = &gcc_seca_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, gcc_nord_match_table);
 
 static int gcc_nord_probe(struct platform_device *pdev)
 {
-	return qcom_cc_probe(pdev, &gcc_nord_desc);
+	const struct qcom_cc_desc *desc = of_device_get_match_data(&pdev->dev);
+	unsigned int i;
+
+	if (desc == &gcc_seca_desc) {
+		for (i = 0; i < ARRAY_SIZE(gcc_seca_absent_clocks); i++)
+			gcc_nord_clocks[gcc_seca_absent_clocks[i]] = NULL;
+	}
+
+	return qcom_cc_probe(pdev, desc);
 }
 
 static struct platform_driver gcc_nord_driver = {

-- 
2.47.3

