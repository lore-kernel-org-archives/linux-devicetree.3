Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365367;
	b=Pzw+zhfD5/V27NuYrPx5hR3bIlk5FxSi+dBuyVeyF1zExi16y3PnzXGxq4eJiissdyZo
	 LU6XXSfrBdq728i9NjXFgz/2yLK4ObfAahEIha/lRrwgb+2wEfNvjOZ61iHCOjcvdIJaR
	 xcVu9czTCUPa02W4TYk25AnJWWr8fkmJ7R+PCG2CusWqWiDMk19xsVEU5nJHKc/NrxYDS
	 g5C6cEbp9EhI5HdATxwTfK6zVmwYNHCIiWEYrQgvGHk0mAr1GIT7Cs7ov3+3eJdKVvnC9
	 wob79ewefqDylVpgA4KjCowccKb9cL7jv2Fxo1gK9uZgyDJpiWCKJogeA7waqvfcaxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365367;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dz0nFI/DDKpr7x3qdays6fLpfPL+47hbBYXZVqat88g=;
	b=3rBDLbWqwupYRYzqfgkbxUO3LvO1Ba+jqk6KtA+NoHOIA8Tgz4yO9pYl5WFI8frWjxMI
	 rwUgiNGLJ+YVYO6VRQYPeeIPrMK5dhco3Q0urAkMlsPMxctNx+u+Bk6o4xvttWV71j/74
	 d2gpPI1AM2WGnhcNM9FvXnDGUMSKZBjOZmh4234I+buJ7BxuUU1COdpxdbiRydwTOGfoW
	 vPEavx8yCLBmnwPBD/HHzcRYLFlLfyRJSojYs4wh0ne74OZuYCmMZQwJ+AstqJ7HvznG9
	 uINV+i4QHB6DBpFdu+jij+LSQFsr/4y0pat/9uB08xqGS/yUoapR7aQIsHnUACBcQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDLyAZMq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjwJAzfM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128E6606A68A
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 128E6606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDLyAZMq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjwJAzfM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GxFc1685918
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 06:22:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dz0nFI/DDKpr7x3qdays6fLpfPL+47hbBYXZVqat88g=; b=oDLyAZMqWOk3qjCb
	wPMM8vZVW/PlHAL6sB2t/8C0h+B8A156L2GzGBQBn5J29UF4kNgKJtKXIN5jPYiJ
	t/1ILd9DCuFrpnv1+o+58rXAE95sMO58d0Kwe+SKuQmENkIjV45DtB/3CkNojHh9
	V8iAUG2roiAi1q1EP9hfiOS2BHw4lf8Y4BubADDZIxcpv8zxPsFtqVzuKViZcFnx
	366wF2hSp9eKD4LRvpNNaweEcpnhpQtjVGkYYAh+/qboktGwlaNRszvrhLf3VgI0
	M5yGg34t/4yUgDsquE52LsLydvTluO4Vv1beMC+RS3txTow5WGKVkzgP86222Dqr
	riElmg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xr6hb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 06:22:45 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a05a4396d2so450638b3a.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796365365; x=1796970165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dz0nFI/DDKpr7x3qdays6fLpfPL+47hbBYXZVqat88g=;
        b=ZjwJAzfM23iCJGz3vmpcSP4UJ8Yid5aIP8CYGjtc4LMZB+eFHzUl5HG1OF6bwOcUZ2
         wa6eBKF+Ym+yN+MxLJyd6execZQ8buDDPH725sJFWJEhiZREhd8Iz+lB4Uc31C64lxYR
         5bNFXqZSDc3mnptBBWN3IvwEGQWxmiLaZXkalD9gvpT9XPqIMKx+gWZRA/QVv08KAPro
         AVK7f/StiziwWIxUOYHn4ZW1WjN+USCc6orSlJHjtUILUP+9X4tRiZWKpRBcQGQmSXYd
         nsgBXJq3wopv8bzylpR5Z89mgRdYZf0JEiMLU32hnSjkCJISQCY02j/1nnVzOzMbT1dh
         5tlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365365; x=1796970165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dz0nFI/DDKpr7x3qdays6fLpfPL+47hbBYXZVqat88g=;
        b=bOb834yGph/M4IffVrRrzqh0mc4xUrz1f30ZIzSdYeP1PiunBndPFgMBOKx3lPM3rh
         c33N4oDHICefjbq9Sqe0bAXum++vKkn54QI9+pYDc+m1y3/Oc6PUkD3c6mqSU/Goai1c
         1nh2wJGbk6W1SIE4LNdudXXCYtkRM6cE8SFVOTtaGQafmWZyfiuU6C7jFK4Ms2bQ0MhV
         N3oodHCC/Tx3Y73H6yHWMVvY6aJjBV7Q1pCGZM8ueUw+1qJdp8nXIa96sQAyppjd5cbH
         Ts4N+1zrXu/KoQVTXx6jnMjy6OisrJoldSqpm1poq7xv4mfhhUkI3XAqBu9YGomIw8/b
         0liw==
X-Gm-Message-State: APuU4Z/Ie2PauTptmICawzyay2Qy26wUjIfAknQuqYnpI1JeQkZfbK24
	xcomF0dk7/VRLNV7coK2zvxY/1yjWv5igSdngC+ZuBY1WjTfNii+manaWsjmowucPls6lS6tpSt
	qQ+Pyx6bS8m6HkaSxfmPTznWKnR2lYa6qqXE5PKMTl8BCqR70sL9SZGjf7rTnyoda
X-Gm-Gg: AZFdTZdG7DwlkvJm1z3UeLCjsmWk9+d89zGb+Rmp/Y/RHt2PPeTW80DiJhVQ9Wx0fPB
	1aYp+OE5qwR003z9UKvtS75FeX7ivlqpDmnKw3+bvgpEBc3nGeHgrG2h2Gm4p0d6eBPyEXJWKYQ
	X5F3dNDOTBNU6fT/UESN9rW3yTGCpEo/BCFxjx2l3NlSC8epNe2mwPQTGcXb3/OXHju0iXX/62v
	tFY5AVsVIah/UgQZJG/dZPufVMuLQpJ0eqrXDthtS+SixgaXONBzrASg3PpahsEk3ojijLnbtYU
	m7stekAbucIIXhL9HEK7LHzLHK5OSp3x/gRlZB4fC6i2O+udy+CVLi6UOvqu1AbgrDArCviWUC8
	7G1KQoZad58qW8ZYcg6L/sK1/94kJ+SP5lSEp9LRkiVZRCGCnXG2aXyf76i0n04yUVxP5BImNqI
	Aywzv+wPKKuRl9MEKyKXiaP1kiKGFFJs4T
X-Received: by 2002:a05:6a00:14d3:b0:8dc:c49f:3fc with SMTP id d2e1a72fcca58-8de2ca50777mr1038380b3a.16.1796365364670;
        Thu, 03 Dec 2026 22:22:44 -0800 (PST)
X-Received: by 2002:a05:6a00:14d3:b0:8dc:c49f:3fc with SMTP id d2e1a72fcca58-8de2ca50777mr1038365b3a.16.1796365364194;
        Thu, 03 Dec 2026 22:22:44 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1397d865sm806197b3a.56.2026.12.03.22.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:22:43 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 14:22:29 +0800
Subject: [PATCH v5 5/5] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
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
Message-Id: <20261204-nvmem-byte-mask-for-split-macaddr-v5-5-13c12a99383f@oss.qualcomm.com>
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
In-Reply-To: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796365347; l=1656;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=UcKk7elRif3m2TXfqhODQI7KMnMI7WOSakB0p82FT5Q=;
 b=4tj/lfwCBD11ZKPfVtjY2sKR34QsmRUUdziJRbTeVtrX99EJ8H1RbZlhASPQ6VnNMNqd331KQ
 4CHZVKdPkDUA0WSzT6ZObVCoCZwPq19WBKnZ/9rm8x8TOqYB4auypth
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b125c35 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=MQD3KQrEEL3jYbjohHwA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: R2uMc7OFR1HylDm8fFkrh_svnHqK6oz6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX+HjFUBL2BQge
 TO9Hy+83YDVJF9sFlA0eX7pU7MR59VjoPfERflMaYMALDip8thwIf4VNTL2Ejz6HgIltFFxeb5N
 Stfi4eoRhCP5cln5g10A5AvEbgjcYy78uBeVuXQSa+QInBfny1dkwJVchqP1I3Z22dKlbgVl9Te
 DSY3CTiHlaXv43i2072dblKo0ZpUHlbxDGEyKFgSH6ioTli+K8rlEgEoeM9K7C6wtSl8OhRDh/g
 RV0SotZ9vLUmCK7/sr94YhkDjs89zO4MaXrys+qr7v6lLNFcg4Jxn3QgDlPxa++Xd0wPwUZ+AKl
 2rfw1L39wwtHczTs1gJ4yVqTzcscce0BwYceKHdOA34M3Z7n0n2C49OTQ1aIzzM2RGWBLnqQnUO
 V/oH7zX0/QUCfEZmAcpHBtAMKzuAxWZl+T+0i+w2EN84rIDwqRS3MgjBUlFnULNAHQxffNq/C0s
 xue52gjUj7JuRzsMkwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX31sbtSscFKrG
 8U0CrdxOrQb74ozFhd6HBETa8IVuFnp6bLGwfCBOEPR7U3NYk7wJjeyb4ACEfOXuaVyEEXsc7A+
 NHKFzz2iJ/huwwUZ7I11gUIyMcFsDio=
X-Proofpoint-GUID: R2uMc7OFR1HylDm8fFkrh_svnHqK6oz6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040025

Add a QFPROM eFuse node to expose the Ethernet MAC addresses for
EMAC0 and EMAC1 as nvmem cells.

The MAC addresses are stored in OEM_CONFIG8/9 registers starting at
0x360d4320:
  bytes 0-4  shared by both EMACs
  byte  5    last octet of EMAC0 MAC address
  byte  6    last octet of EMAC1 MAC address

EMAC0 reads six consecutive bytes (0-5), requiring no byte selection.
EMAC1 shares bytes 0-4 but takes byte 6 as its last octet, skipping
byte 5. A byte-mask of 0x5F (0b01011111) is used to select bytes
0,1,2,3,4,6 and compact them into the six-byte output buffer.

Only 8 bytes are mapped to avoid overlapping with adjacent QFPROM
devices in the register space.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index fdbe290350dd..185db2e19c39 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2116,6 +2116,26 @@ llcc: system-cache-controller@21800000 {
 				    "llcc_broadcast_base",
 				    "llcc_broadcast_and_base";
 		};
+
+		efuse: efuse@360d4320 {
+			compatible = "qcom,nord-qfprom", "qcom,qfprom";
+			reg = <0x0 0x360d4320 0x0 0x8>;
+
+			nvmem-layout {
+				compatible = "qcom,efuse-eth-mac";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				eth0_mac: eth0-mac@0 {
+					reg = <0x0 0x6>;
+				};
+
+				eth1_mac: eth1-mac@0 {
+					reg = <0x0 0x7>;
+					byte-mask = <0x5f>;
+				};
+			};
+		};
 	};
 
 	arch_timer: timer {

-- 
2.34.1

