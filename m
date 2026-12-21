Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839624;
	b=BZ751MGYzuDknADIHupuEDjQkNJlMxhKq53vmW6wXo01oYGGvJuNHflZ8yd1ssNWUSWq
	 pKrwxEZHkxq6n/rPIj7PAgZ6xYq1oOz7UCGthRFyzC10oZJglhgDKU81AcQmxo6DnvKLf
	 L0LD0gE/DMc2cQFoX+I5qOoxS3+e1uEGpd4EgwzMspq/QGlut3LnQpoCcSBRKf9A7Zx/J
	 /iaCdislcAgFfaAQfPhwpLYnnjombUyg4RbSE6vlZALOoXckLEGPB4MjXJ1nYS8m0sAFO
	 x/BW+0l0Gtedl0gARRksI4h9FCaqjs5o0HAtyYGur8rNz7lxst0vbyhX8oRtybLPDGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7qfQwsbvBcaPZfTUo11UawUlpAgICAX6wBt2giyAZYA=;
	b=5gDBhYvJ9eDPpw74ftX+8KWScUwNXo0uR/CzXXCR/xTEEvUicrJFCfB1skbwvJiFTbNw
	 znLkCh7dF+qXSX20Ze3tiv0SPEZz2OBnykkK9MJ0FHcVrUROQLNH1tkdoh0v1fJ6STur2
	 zSu1Ks580ntVmBCgcmGR2QgNt+EVcOWFUdBpLpj7anpQUvRkwL7dHvkgnR/LQb/7rWFbF
	 kmX1sjlNRKWShK+N1KrsKsD/ZSG4Op4FS8o8JHynqKEoTCy2JLgLMG33X1pIYnnqDZ1t9
	 Ox+vsoxeV3WULDV09r9Ew1FWctfXezmivaYGxMpl2nrUV18eEOtvC2VSqrCuDBBDOhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oERCvLbo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EZBtfJq/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A400606A338
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A400606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oERCvLbo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EZBtfJq/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pi52530531
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:53:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7qfQwsbvBcaPZfTUo11Uaw
	UlpAgICAX6wBt2giyAZYA=; b=oERCvLboa7sn/vAKrKi00bu4zOuZULWa7hOsHG
	miSySse7fVxYM6FACnEnP7MdQ+4eUgYcztE48EXMp6pqs0D48jfj7JzCuuRL57HV
	gI4NmFE/fqOLvtFXp/85gZKbMOtvMk6Mm9Re4+FtL7jn1MGz0FNze1J42yvBx90b
	3IHJ37Dj8f/PCSYgip9BAIw3ZeovvegtbLCHON6DtjUYPlhDCLaYgYBre/UdGAy3
	TyYPbNey3Tvq7Y7v0Ycq1xvLFrRpTWoHbNE4f0sqLyzXv21Y0qz4d1iiyl9U+f5F
	kzSq/ctKrHifxMASgoHPNRcS/dwV/FAof1kIjV/J8binQB1Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rg75f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:53:42 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so3777428a91.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839621; x=1798444421; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7qfQwsbvBcaPZfTUo11UawUlpAgICAX6wBt2giyAZYA=;
        b=EZBtfJq/g2PgP7SDASmaDomdFmngu9DBwVNUCB5k1yJkp8tPS40xuMTiI+q6gEaACa
         lpdLGYtlowCELlgxpgPeV2xG3j/kYAejDjen9vxa2LDi9Qp22hFA7E4BADcD7uwr/3fc
         Nvt6WMhGobO42R3MAJinlBtTeyrvcdl8JTD8Y76jCSCBwiXMSm/7GbsDMIwQndLOL76X
         wD5m83diEJ1QzggfyWYVqZQ6MGHSGIg9N2EsFOYLYNQOj0wGFP2b2yomMbFM7YPcLLn+
         TRRH/wkxWU+QCm2jexzWZxI2Q3LeDrM0cFASjZX7h+mo4R+2Wq1MDSvsSAobZE68wO9M
         Z+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839621; x=1798444421;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7qfQwsbvBcaPZfTUo11UawUlpAgICAX6wBt2giyAZYA=;
        b=RwwiCEQiYB4hoYpTwbvUiqJ7diavVQbB5kvNDI0msTgUIJRSkfjVOD3Zx0RT4+Qmv6
         5Is1JXNBsmOgZQDjhGMMvuca/oYOslD3ad/gZ6Ueul1WGREA0jbPUszdBp3+l4eHJ7ED
         bqyszIbP0M6EQI+Dbk54iHXK3s/ekrcovVo85o2sE6SgTSyUO+3QOV2WT+UBYMB8bnPX
         r70xCGXsj5Nlky8v11dLg6ie/DxDms0XHeV/864Uzmihv/xjemrtT4wUA4Jxd0iGVu5k
         bA22oFJxsn+l6bsBaNIPM2X3gW93gHxiVRN7gubvFD65ZsS+iJwXyAoANAmwPqIHifOu
         0vZg==
X-Forwarded-Encrypted: i=1; AL+hErESxy5f/CL1wAxU4KShpiy0U8pdKWisgEl1P4Zl0GaQ6ENf3KT1x4B5Yh0axTlUETLkgU966dltg9QX@vger.kernel.org
X-Gm-Message-State: AB4q+uFdPxHxbZZVic+x/plcT58PgFlDnoYcME8neDFLt0obDri7giFZ
	9/lqZ7J30C28VX3W5nd4pgo56tDbb7W2hpp+QtiHaEDyqYMY4R2TpA5YwrQzN1tC+0rBn1bYx8w
	SyYsutgNVbfRFf3fRmnu+Y5iMhctjX/1w/dcOBvoOJZ6AIcre1HyQqhHtHS/u6HP/gBVSe67c
X-Gm-Gg: AZFdTZdmCpCTsrQH1Hvc5WqNr4reChGdV51QARQmmRffs59XaNj4Sxstbuzu/flsAW5
	OizdZ07chfHG4QDrwWxqcD50wpsvLxiEE6x50msAswaW7WKRhqhkDsCtA6tC6qHStoqqN7vooFS
	bh3eMPbVaytX9Y/VpcuACM6K0ClohVMPpEzeXOpKD2c9LcNBb19vCOHKepuhbAbMnmr0uvbfBBP
	q82hdwEQyFvWduiakA/l4tWU70kTzfFZVQP/iT3aeqY4YbnTSIX6f4AqUoYKYNPuCpdm0qPR8MG
	nrrkPKmJ3OQHAqJAW4Wo1K40EQz79iXZFP0PnJwI+7HKkXPR75QzeVFXEHTgoYb6TU8Y/bzictF
	0lyqNNJsFnLz/8odRswVoxAyA6EgrtjohQHgNCpcld4pp7MrGz8y/aBMJ8E7QAk5F4bWRtKZxv0
	RF+0cqqxjispO/xoAc
X-Received: by 2002:a17:90b:5111:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b9b3d575ccmr3732967a91.52.1797839621487;
        Sun, 20 Dec 2026 23:53:41 -0800 (PST)
X-Received: by 2002:a17:90b:5111:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b9b3d575ccmr3732957a91.52.1797839621045;
        Sun, 20 Dec 2026 23:53:41 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm10137486a91.16.2026.12.20.23.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:40 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Subject: [PATCH v2 0/3] phy: qcom: sgmii-eth-scmi: SA8797P SerDes support
Date: Mon, 21 Dec 2026 15:53:13 +0800
Message-Id: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOnaKGsC/3WNQQ6CMBREr0K6tqStCOjKexgWpf7CN5ZCPxAN4
 e4WdOtmkpfMzFsYQUAgdkkWFmBGQt9FUIeEmVZ3DXC8R2ZKqFwqceSD8Y5T4xA5GRdDl8W56Lm
 1AjKwtTQSWFz3ASy+9udb9WWa6geYcbvbGi3S6MN7V89y6/0ssvxrmSUX3MgclNGZONXF1ROlw
 6SfceDSGKxa1/UDkv6YkNcAAAA=
X-Change-ID: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839616; l=2853;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=UnVx+79Rs/dxJ4pcOz0QPZqylU1M+vDO2AmJ1uGytbU=;
 b=rcR9eGfQ7l3gmCvc9ju4Lul36+kHhAXgkGhQomwB1zGmCRYUXIh0aMC7tp8kpvtJXHd2gUZ7A
 dUy6iud702oBS1Xayvvl86dJWjZ2U+M/Op9ODbkmc7KRXcm6w4yvqxC
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfXzIyDfqu4gEnj
 qetTE526EKujq/ef6DpUhhl+JKkCYcfDcpkaz6on40Awm5fapK8t1zTzNHJQl4Pmi8MTmCh/WUn
 P29PdHOIJprZ3hYA5ALLiE9awe3scxjpJBxXBqWa7x/oj/lBmawsIVibXhLgezzsvxUruimhPQi
 va5Jxd8HD1DqbLCooNs3KCe6N5oGVNqzW1LPJzIuBfZAoQaW630idH/v2bo3EYnCSti3yBKSbkp
 ySHPeTakjqwC4WY7oLeo+I5RiDQOcxquzG+wU9204sz287c+sGcjWSbum3n2fP2myAVS0MvCsxM
 ocnMz32vyFynOyL4jPYfOYqvSLagy3ziMhOoHm+pXsVP0HIBpae37EC7z714+NuO0n9yvyw/tKW
 rYXm9bPG0lQp/3obR0ot2LRwIXrOkVoHsP5TkiWQtXpdD8DF7hwI81eF//p7QVUis4SDPTQZNwK
 Rr2TDoZNmJKAIO6iItQ==
X-Proofpoint-GUID: UHXTgHFqc1YhETgerdNiM47c2ElPFcD6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX/j+++ekmrE3y
 +lISy7E88HT2ugb5dbIW4ExwzT7tZsTm5tqESKRfAV0cIFNz9GWGLZgzBxZnlRLxQ/tOkqmKkS8
 1SjpQ472xaGIRCjl9t3keUhJGyKVDLk=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28db06 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=JfrnYn6hAAAA:8 a=j0S5Nvny_TmOyr5gw90A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: UHXTgHFqc1YhETgerdNiM47c2ElPFcD6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210022

This series adds SA8797P support to the firmware-managed DWMAC SGMII
SerDes PHY driver. Unlike SA8255P, SA8797P supports only 5GBASE-R,
USXGMII and 10GBASE-R, and has two SerDes performance domains, one of
them used only for 5GBASE-R.

Patch 1 adds SA8797P to the existing SA8255P DT binding.

Patch 2 moves the driver from OPP to the performance-domain API so it
can handle more than one domain, and describes the supported modes of
each SoC in a table. This changes when the vote is applied and dropped
on SA8255P; see the commit message for details.

Patch 3 adds SA8797P support. set_mode() takes the domain and level
from the SA8797P mode table. Moving to the other domain while powered
on isn't supported: on SA8797P the SerDes is connected to a fixed-link
switch port or to a PHY using a single host interface, so this doesn't
happen in practice. In USXGMII the lane rate is the same for every link
speed, but the firmware scales its bandwidth vote with the level, so
the level has to follow the link speed; this patch also adds
set_speed() for that.

The users of the SA8797P modes and of set_speed() will come with
SA8797P MAC support in the ethqos driver.

SA8255P keeps working as before. Tested on SA8255P with SGMII and
2500BASE-X: networking works, and the SerDes vote is applied on
interface up and dropped on interface down.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
Changes in v2:
- power_off(): also set the genpd vote back to 0 after dropping to
  the lowest level, so runtime resume doesn't restore it
- probe(): return -ENODEV if the single performance domain isn't
  attached
- Link to v1: https://patch.msgid.link/20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Jichao Zhu (3):
      dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add SA8797P
      phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains
      phy: qcom: sgmii-eth-scmi: add SA8797P support

 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml |  45 +++-
 drivers/phy/qualcomm/Kconfig                       |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c     | 292 ++++++++++++++++++---
 3 files changed, 304 insertions(+), 34 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e

Best regards,
--  
Jichao Zhu <jichao.zhu@oss.qualcomm.com>

