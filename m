Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587821;
	b=SHIhUjQY1YPUgS64NPec3wHfVkeDxhEX/aYUyAhiKVGfxWN38RVe6aoNJ6Ep5PhoGrBs
	 5jOUNQNl+wONnitzii5tbjcTBYcdJ5ZdYW2ym3TouNTVRZ6kzAQOsegpbOJjqHwAZmw4s
	 xmhMEbDEocWfGK+3fF5h0vAZT+GgWaoo2hcVz5nxNLflqJI5zLkGxeI9OBvzW9NTPGYL5
	 OqpmvButQH+Az230jmCF01Kp26BfSTMNTxVF3Z1lSUYz88bPrJa1yO2qVMDGrH2m/xS2/
	 0Nf9cYJ3asmxnYA7gSY9RClutIuu0l6O/qC76a0cWC7VSV5p459HkCwWGIPorN1vnaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587821;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=;
	b=wqxXn2TQJtl6UWVOx517PNIYiCi4VoN7yuBzFIrw1w9cWA+NrgCQnmw1eoTq0YzeaoCb
	 iV/mRBDBfywLu36BXii4TvCgqyRMNmmgeOCPGMnAnsMobvI7HD3y5sP2mfet70eyo/Bwn
	 5jnSDdgn9ZQykpQaWc2KSDBIVBr5cqs+Ljp8jApKAabW0cQk3NOjEG38/u3BQFxY5fma/
	 opgqLLOHXCnMy796rn6mFnfoDpGqWsqL8XNKRU71J7pxqp+pwCj8fzrawOi1Kx12LP1Lv
	 j3hSl+OE+h8FKzGgO+tc1ITfOn36N8YbZxQPgNY3m8DidQgIgWi/SjrJS8ERj/hcGgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h7Tgdy5Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GjJImD0i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78AC606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78AC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h7Tgdy5Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GjJImD0i
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNRD2637307
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:57:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=; b=h7Tgdy5QA2t3iC/V
	u6hjV5QcjM+lPflzujBEkyI7vo/UzYt+rQOdUospQ4zQrqX64nHYMuGhvF4N+8vI
	bFJJ3KfzQRX4c2JRMN0IIxMcyCUhNqDNmMg0MSUiTXG+1IefTF2d35+9p7LE9qyW
	CFyfGZWrQ7YwF5vC/ex86Lca2VkAOIs0u/gcxEfuqbF8AAEq7bHCdEm7XNcHjXGX
	N+H/767129OnqqxQff3aWgHWB71mFR6ywoQq10MjsNW9vXzml2yBo5dX5dZD22XQ
	FJLYMFrLiv3LSAWk0BcDAYrbY2VDMPPLH+U/AZOlXVuwUn6OA6O6kz8kYi9Pwtwl
	uC/0XA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8830g9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:56:59 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f56acfa90eso7967795ad.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587818; x=1798192618; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=;
        b=GjJImD0iL9SIBj+xse0XR4LJPavS4/hQ+Y1tGW5tZH5myvh3lpUfIUcE6FfF35J0Oj
         M6RN2fwOFLCucQ3mzSrkslsU5D8PqeaSlWhbGROUmpWJG07pvg5nu6pEyShSz1yGNzUG
         8e6VGb8CaSXFkwM9oG/DT6qMCNLwjoIcJri0ub13dm9Im7SHBVW2QBX4hjMlMTav/y9N
         QyIbOQHioDsYtg4TlKdsXUYs0OvCpRgD+UbgJGGLpSvlKwmlI/lbNFs5NJjY23E6VYt4
         V1Uu6AoMsLz2IK4yJzDDkSnNcKziRUeP0sCbANjgVZxeELf7fAb333HKWYI9+0/zxZjn
         WxCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587818; x=1798192618;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=;
        b=KRB8rhFkqe0q1/bunon7TB59aPKFH4cPluDwBgOz71xN5iepJQUhBUPjjCBmVwyHEg
         MBBFfAijUVQXpX2DLAptnQ2hXL6dUXuTsQb/tbEhbPSV47SiEQIXZddiq9PdoX3AGjWg
         7m/bvEnq40LbKN40vM1L9QdzfyPsK9RuAgfAnLhU+v1TopgjlbHJsfvdEeG4YXDtbVwR
         ulYWfaIAmLqwIB6SqC0JGcHCem4dopaqDvf1XjCZoDzZuCx2gWdmA/MSOZDGk8k2Yf2I
         DQA5jxA3EUAsS8IcKHYkQs5ZeToDbJFcATm6jLpcsmIQchrF/2BGNba0lHCT4IYEEC50
         i1FQ==
X-Forwarded-Encrypted: i=1; AL+hErErKmKOoF2OmvIjNCmFrXYGYoElUciwvIc3Zf9YbPuNmNAF+KEn86TrNHIAwN8RpTanWEUV2VrRx0hG@vger.kernel.org
X-Gm-Message-State: AB4q+uFql6P1refE4aXoJb8iwlOAcB9K1rx2vK8sTURQmFrwUBvaor4y
	i7/EXFuHWsL1CQgcLXCSIka7QQgIj3h53r93Z9yIhT0B36hCJLnz1Lxgc/2PQIDF5CFZDZfOSox
	g5tck+cCS9Du2yYmpNMtc6Ppz7sDA50+p+fnf9wAHITM16ylWWdZxumgfk9vKUCS7
X-Gm-Gg: AZFdTZchFTiMqZeOioT+sHLm/aqeLh8cfpHK8ngkeJPQyMuiJWA3xkvPjPff7FaCtII
	aNiPjQ3cddfVWsRU6RJ1E6x2JYAkn5BAmb/aP/4Ga8bBc9ZE+2Ohhhs7TOtmpfPJiESr1YyfSTe
	mksGRM/czkcpFoS/eKbxeuwmVUYouqDZJUJKg6qAKEDTyWHw65/AjreJWTFu0S3LWvZ0EPYRhDp
	5HgUXY7GtJyi7v7g3NOqv7as+MPwspsQ8SnhTepvknIvzdrujBDmnyR2dL+RCIHmGadnrhhxEtQ
	GUN9cfqbfVxS8y00mU49kIjer/0kdHDxGyc2W5Z9dJv5BI6ydvDStkwVgGbKXAy4+BDHxrRhetN
	zrFRVmg3X+/A4ror7GtINGzNNx1AXGiAt7bz38SBHTbJqp8w16LCnTgTzdPmwTfHjuyrQPQyItc
	GrbsACbenstLj1
X-Received: by 2002:a17:902:d4c1:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f548b69f85mr48098775ad.11.1797587817880;
        Fri, 18 Dec 2026 01:56:57 -0800 (PST)
X-Received: by 2002:a17:902:d4c1:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f548b69f85mr48098445ad.11.1797587817326;
        Fri, 18 Dec 2026 01:56:57 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:56 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:49 +0530
Subject: [PATCH net-next v6 06/10] net: stmmac: qcom-ethqos: set initial
 RGMII link clock to lowest speed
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
Message-Id: <20261218-shikra_ethernet-v6-6-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=1578;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Q4CC/jsFOoJCCbmovqUWM2FWM3MYuIPA9ncYg2gBbsg=;
 b=BGX+0k9bT1DeswL6050YNOm7G8158+QnXM5W+Rnb4oNj+oYX7qqUJ25pvJWQkO3VChYQmRqd9
 v/sHRCigf4UDbYBu5MPILZEkUZFr3Gc5IX1ue9NHnKb5I/h4XtehoJc
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: st7lnXs3VlWxZcsxr7wwcZ1FAp5xOdwJ
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b25036b cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=pwD1iIOGdNV7nma60yEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9GidPkyj/YYE
 GY+hvWvZ2ojpRb0gnMbDmWDKRysCp+Lf1d5dNyW7XScLmUdbtsJaiJcBGeqf/d7+jvmdA4Nn+YP
 vxl20bFtT84h9HCOXw6HxrHEpJkElgZosHFCI6TBM6lJFbkxVApA+JcjEJtJGjs2lXllPXUG2nM
 rHtHthhR7LcFoF8fY1b0n3EUJrJk05Z618QLc0QGTMC7N56fPb28UgVamsLl3vlQ7u12Dqzi7Yu
 qoSQtyo8siQxqWvJ+DWXuzWkBAlGRVoGJLIi9I/EJW6ILiRlScvfxgbb/YaUYtq0n6sooL4HsmO
 WE4jqhNnHpWVAQJtWAA8R0wAxlSJvi7qDCOT43ADBk4RQu3uLfPf74hJ4mXCxcisxCYh90KQGI5
 6l8u7p4fRW0EdsBB5c9FeVEpzYhfs69CUG6D4PWPzdAhaBVk7RRAbEGa4hXwj02wNy5FtBtWfPY
 kxQEsOtVaeYD1VMijlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX7xE5gme6rVSK
 K/CUG9USJL2vHsuCJf5PO7nuDiuIvpfQv027Oy0JhiUKyklaTJujzjYwh2oaiAgKpm5HyWIP6hw
 /cA23hcd+QVBBj73uxbUfcD9ZeqV6qk=
X-Proofpoint-GUID: st7lnXs3VlWxZcsxr7wwcZ1FAp5xOdwJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On probe the RGMII link clock is initialised at SPEED_1000, which
translates to a 250 MHz source clock even when no PHY link is present,
drawing unnecessary power.

Initialise at SPEED_10 instead; set_clk_tx_rate updates the rate once
a link is established.

The DLL locking is not affected by the current clock rate. This has
been confirmed with actual hardware testing as well as the fact that
the existing code performs the DLL lock first before changing the clock
rate when the link speed changes.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v4: add some details in the commit message to address concerns raised
by Sashiko.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 3d9117481639..48864b9b06ff 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -828,7 +828,7 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 	if (ret)
 		return ret;
 
-	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
+	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_10);
 	qcom_ethqos_set_sgmii_loopback(ethqos, true);
 	ethqos_set_func_clk_en(ethqos);
 

-- 
2.34.1

