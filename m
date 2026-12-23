Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016359;
	b=0vwqm0MVOjc/mjaZngl6lPi/s1BxltdDTPUKsydbz2klPqcVf8R7resmvxI/VPOVY/vl
	 CeQB5R8f6EnZcLyxUf9DYBzBHZDUk1iFrt7mE5dBTdkDleUAUs+QJWuZBCu3sccXj+M8V
	 5cNyESvw6Do4NFtGQa41RZ3E4MfvwyuOl4gFeufMJ60QjtT4xA9zJ/lfraXPJs7AicBLK
	 9JzDmShni2A0XlDWnF2gbI1gGvFdTLmjIFYMiN0xekpAHve+z1Mnt/cXnDAJXMfbGy4I8
	 KmXUJVNBafTGxxl4AtEo2xGCv1WTESRc1sM6lmICZHPwDvOyD3hjqatgaZwiUfP/gtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
	b=QmT9/PrKXOs1QFMyVyqAsvn7mM0V8RtG42eHrMrd9/+gEXKhy1/vOQL1xQMJgM7o+NiC
	 LaEJ2qjj/S+Sr2/y8/i1IsvagKCW8/vQeCIJkaoLZjqkdS431W66e4Y9f5xkllnjKAbtP
	 UsUIohDEF6VkjNKJV/NLrlwpcLJGQx92yGMEus7TBFG2n11ttxnZ5zMgXX+l0EMWJO7fC
	 IGAcf1UnRbJVskphYnti66jV3k2iUavcipzXmT22tak1gGIL0p9fSpKclOWMd9646ciqy
	 0relxtcsQ55rlJC5OQwWwdbJj6OHcOf+8gbCdkqms+laH1OPe+mi1SmrKTwLZxH03jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O1RKMfRf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=esQ4gOmY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB1E606A337
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB1E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O1RKMfRf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=esQ4gOmY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pOfD3637734
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=; b=O1RKMfRflZAITc2c
	77uBJg7lSMyxhMMOmpmhaJuAEKgk50tHup8cLs+Ve74rMoOZj4+FuhBLMymtKAjL
	bl3JfiWGP/VOWXukbTLarfEkpJ3wn7m16gfHyJcL1IfNnfU8514ucCI3hB/eTx5C
	dB5lZVXrb8blbGSo2z52JaASb1J03ENzWONLGOBXtiRuX1CEPga6ap/OBdv4PxKC
	0rAxMvd5sY/8cVWnGBz/NAZUFAK3jPfCEuEqdqA6GGSUbeegx9M0R1SfcG6rUPsf
	qUIwCzYSRRX1KfrLmsXpqsk44v+4E21yDJERcy9jFwBSe1BP6LgMGlgvsO9Ob0XE
	27M6vQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp1mk3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:18 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71d93650aso20240605ad.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016357; x=1798621157; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
        b=esQ4gOmYBeMiPz5QhMBMmgetjV5gixBD4/kj3ZW88CFtfZgIYZIq7T71XL7UjtqRIT
         GBs7pZHbUollqEdKh6TTrBUc/3ITpRFuJRvdn2CTE2r0Oj+mtyNUnfYuCc6Xtq++HHXf
         j2INJ9zoewAIp1VYfYwIp1S0EJmCGsLNSU8bsAnjn7R33RvADTg41R4Q96nYEcgLoL1J
         KcYDwPqf1cQj2uSvlZhxQdJypW94lEl0Nea39H5JPf47kI1vJhMKSojRiGwYVGpXT7Xw
         BUSzvIunDvv5fBnk/FOzTp9x/zQqc+LiXp0+X6Dl6woQGlhWyfci6nk9oe+0Lr4yRXq3
         y9Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016357; x=1798621157;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
        b=Vgri0HJi9sJokZckShW9vI1Oj+QBZElTO1GKQSmBzp3jNwlLGfigVKTjUZ4YfJvI/u
         vQgz4NBFxreXAaJmBDXnTawtrUK739KXeiwSmV8VMKkoP/62ikZSzNEs0xlLDbPzCQb4
         5Legv0aioieaFeHM8eVJnfUZw5bA46H+c83Z+DOL2Z15Yp6Un5Lb1Gf2vhy+pM63R+JQ
         1a63r9NkQkkeRKIYx26/sXoAB5cZUOICsyabQDSv6SBC2ZIg9q/7PaL0uSmErHaBOfvx
         sJNEvXBNkgWiaYXh43F8ZsYGgi2v6Pb7fk3Mr2sawYJRY5lLnGhPlEWc9krpztU0wXLw
         A3Wg==
X-Forwarded-Encrypted: i=1; AL+hErGPVBS5x4QUzcLVKAhwDi0IIGsIMq3UPq/SOeQkiKnzDW590pCc2mMujlVxeoUA//vbpRsnuMpqH2U0@vger.kernel.org
X-Gm-Message-State: AB4q+uGyCPgKRLDAYuflK8nm8jkpRHePjwqAfou6aT++LqY9NLcQi5HV
	o71709FamXci5yKjHxH8ozQVPvtqbyRVZVRdX/SpG4doO7Sje5vo20sZZIF1wx9aOHuYRvl6Oh9
	SgYjVIeuiqpav0BG5MFsNHBAhaKqOF6rIynpNq0aQ03yfkJhGMOPU8Pt+uFX6+q06
X-Gm-Gg: AZFdTZeWSbfFJcQ5NzhiHYbV40vKkaVV7WXex+0tvdMdazLxEElti0RHVNsG5MgSamb
	H1cEb/59g1yfV6wwTtkWzjTa2+ZYVyk7UHYUZ+s9GuM682q4p8IwV1uEJ55qTsphM70VYEBLNf0
	L0HIkdbw73LpKw+AI55wVmzB5T0ReZ0AfYIBqOWxJHPywrd2FLdbCEe4mMk8sDL8PmiyJC4cBaT
	G7suSeetpK/ugMkviQYorCEvwPthiXO3GcV6f16eqZo+24VHTUQ1wT+uC3d2ObLzFI21fT+Ox8U
	BPzOtaJHl6KfC9DvYAWNdvPeIrk0Xy70bOLnIPmAllSvKEVuuBWTVecQYLKkwJWe2jvzr94Kq6x
	6ut65vV+2+Lme6Qa8oJ0+ZSL2r3YMQ2zpLFujyXO7nYN3ibHm5FlVBG9pm/IT/TVjvI/1kY7l8D
	DLj5ADS0hV7UplzfOXC94GTxR7ab4wEGOr3MPaXMqSgRQFyFf6iA==
X-Received: by 2002:a17:902:da87:b0:2f7:6fb4:cba6 with SMTP id d9443c01a7336-2f7723dafebmr43568465ad.57.1798016357493;
        Wed, 23 Dec 2026 00:59:17 -0800 (PST)
X-Received: by 2002:a17:902:da87:b0:2f7:6fb4:cba6 with SMTP id d9443c01a7336-2f7723dafebmr43568165ad.57.1798016356883;
        Wed, 23 Dec 2026 00:59:16 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:16 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:09 +0800
Subject: [PATCH 8/9] arm64: dts: qcom: talos: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-8-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1226;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=fuSo1Ga9NyEYeriNJKiOIVdVFXIB2TCIgqJPy5BFtt0=;
 b=DW5YU4Kw40n2CXSTf6enNnU0aMpU2FEdBRP75tsNu3haPa8mupW3xZt1sQ+aAseIbqp14CMxY
 b9QM6JZ0MHbAT2IhTPfhhmCDmMWgEJhDulMRP5F5L01q17cb9nt/+Ov
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b8d66 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=YMLgMSQPQz59ch4qUPEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: pL3_ipYQ9EsycQtRn0OKLRah6rG9x6cR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX0p4FjHHhR8dU
 bQv3fl5Pmzp+bhFnpthbuU6gUiPTla01qH4B7WWD2zrutok5Dne/EGvcSub2hR34WPVs3r0VwdK
 FIbNqKYI4/21nI92PwZtETz8OusJkVw=
X-Proofpoint-ORIG-GUID: pL3_ipYQ9EsycQtRn0OKLRah6rG9x6cR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXyc9GpuAjvx9Y
 wL1cXgHl5x1LSuTgOXRDutxTk45puoKE+/a/F88CS2k9yhzX55VD01G9F5W4Ldd1gplJTd/7zXY
 auSaRDx9+yHZapepom7NuUzgPQwCdJNWjBLTSiU7088BYAA2PLMaQwt4Y5HBBCGjXqTbUGXWf+z
 G+aSq3Xvc2ydhkaar67xbC6LYZyw7JMMYdSN3VVx2ij4KvioNCFMmUMclWgPKq4lIb0zMbsVwWe
 olR5GBWPS7qAmdyFWguDYlL56k1HcZDn08XTyGv67ZcleYaZN3oQgHlKjBKuttG285s4/l4502I
 KeszLnnEt9zJb80c90/2P0gIQuruvNsJM9RPd7VSVRP6C9duBrM6h95RfpKgtqLJAYdHY3jgXQC
 V5DJ1L3WvWjJzVKyWvUkGo2nMsh7/89H/Pi1zrq3V6sZAYfDtW/n8UHeY93eaL0L3hSQeXJkDLV
 HTjKHq3tM3G29/ZIWCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Talos firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..0a155531024a 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -4731,6 +4731,13 @@ minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};
 
+			dump-table-sram@2a010 {
+				compatible = "qcom,talos-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x2a010 0x8>,
+				      <0x2a734 0x8>;
+			};
+
 			pil-reloc@2a94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x2a94c 0xc8>;

-- 
2.43.0

