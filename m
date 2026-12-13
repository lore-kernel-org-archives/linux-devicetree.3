Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148538;
	b=ibo3B3eu6tpOdfT0gf3Zos8fOg7XcG7q7AuVF8gMQU+SaFN7saq/oU2WBw30HAGMFeMb
	 UYVFyQodx4uM/DT0e8GTcJ3KOj479PZ15sg4CkUJ33uRXsD/nDNTKZA+B8XaLPEWDXrWU
	 Q3L2Wf/QhNlGkfQV9cdmoKKXREEXQanXIqDJWbrsedhwirnLpXG7qW0HHIM8IHnamkAt1
	 1Q+fWTFscIzW+gWocGhImF08LFdrpGqKImwPe6wNXpt7F2fDL/no+DNtlyajTyBFH++ZA
	 IE2qsP5Ij2qpQ+8X6PSnEQI1k7WLqZfiUiiZn00sjHaHGOV/qA4DW4L/gxnAbpgYeqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2XkKtPgGKh8CZsUdMnO2GgJCz7vTjbpw3l5IigS6wrE=;
	b=UrgKA0zVhD6RYqILmA1Ta5fDTsJk6eZLO73MkqBFJny5EEc5y+Us62Yd2tsBFgyIa5K2
	 StgSI++rEzLk0deoMVzfPmklf4Pkz9wcqqDsaXflObceWGR/Vs9GH4EDlW0D6mOWftprv
	 aHrZmqIEkeaV8CL7pL2XHcJo7iXdLGDqifok6Zw9whVN5ryw7uRiF0Q/+H0XhusvlhBtW
	 Iz2LVsbE4VT0VWGkmjPT0ZqIv7QNiwcswfq6NVPnH3oDTsw/YAzwubye2PQovEoNZfPYh
	 loMDMpbVvzVOnNhGQljXTjYlQ3CiwKXH5hJZwBF+D536iHO5WWwHUTONNGMfZIwdDfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jsbWrTvg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCJxmgCA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F79606A682
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F79606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jsbWrTvg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCJxmgCA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaTwK864591
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2XkKtPgGKh8
	CZsUdMnO2GgJCz7vTjbpw3l5IigS6wrE=; b=jsbWrTvgvPCsgi3aaHk0WQMo1F5
	9s1CWWI2u1GR6BQMAifjkJsjnMQeOGLcOSaZE+W6WvhKG/VRtbKdehQHrY60jtIU
	qmBbCHXg/ol6uQ7Zi1L73OyacdLWGRg2h/+QJcXRRxWTim5TrFhsP0yudFv8R9De
	vZOWb5R0sRrX/tCCodX5VYm+ZmlFdPUnLrWiosLgLwx4N7HCDOcsyqWlwEoB+Mpz
	FRmJ2jWboOJi6Sb//VO+iRnizcDSPYgciGxe2pqst5YPoq9pNjDzwF31P3aRY9U+
	kdy0zEn0vhwclvRZ19L3p9J76p3ktzlNMItEvBMgGfNX1UlIBYtaKs146Og==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykva8cp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:37 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so5444862eec.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148537; x=1797753337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2XkKtPgGKh8CZsUdMnO2GgJCz7vTjbpw3l5IigS6wrE=;
        b=XCJxmgCA/oOPETjHC+cJIyr8xkFqXwu9agSWsG1Eob+r1LcpwQ0lmrnQv6GMQBYYUP
         7tE9LFWshdydsOXhmrx0g00TQ2ELQzj3XnymBvjPsPb9lSIPF1i9SiCijPEbbILjaNi1
         Nz/0yZ8lx/9iXU8aFh2w3+nmHoYNNB8d/0Jnqa0QIxEjs0euludR14dpJHUEkPMXYwYQ
         7GmwoAk+DZCz+PKiM9q5S1AWQAdFut/eVoir8V6HAZVjELeme28LMKD7sG+4Gi3MTl5z
         1hDWcJQgadEvfxdxONb+WnpovZl1SK+xb/t2Rhnvt8tUDFzs1cnMCnMzlrZjsB7lJ2Az
         T0YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148537; x=1797753337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2XkKtPgGKh8CZsUdMnO2GgJCz7vTjbpw3l5IigS6wrE=;
        b=ir2oqCTa8E8TSyPvRkPyZ67fy+Diym+G+Z38maMK/A13ToxkF1P1ICYEV/vJXDHoBW
         Rk1eHHhPnTWtbWF4YKqp+fEQ4sq/JZKRbR0ELTowtfUNU5/+w6X8aaTs0JE3ZcTSw5WN
         3jS3Qp7Ob04R4zseoJ7Q2y5CCm1tJ0BfbD4U0f9WApGI+Gnzp8ZX77cjnak7UVLGlk7y
         T0/SEPGBTOj4BqykVdLrfQ5X+4580lE2xCgd3tB4oPADch1+WSGnC23I5Pfcrw2LEmhn
         4Y1awW9NjFM96TPrm0AoZkClCwKfacjfrcqzeA/jmQYgYCt4fwkKjJV9YMSkLQnzp2f9
         0GlQ==
X-Forwarded-Encrypted: i=1; AL+hErHPenPniw3TmqXtYy7A7j5zWvZtP87A82Jt0GS+MGoY8PmRZN6TGfjXWMAbV2+/8j5uLYuDszOCO/zg@vger.kernel.org
X-Gm-Message-State: AB4q+uEmdM9HDtul49taVmQcRDfkoS3DjIJNbSIb7R8VIwschE0Jvo3s
	Ah59C4ezOkcrC0Zw5kKW7fK3gdgUrDgEHU+OTDjDtmfq/s6xLR6u3YhuH9xuGhWVzgBa9pU86wq
	QaD8muIFo7Fr5iMq24aHWFQrDAgD3naOG3o9rmjKXL4ObEN2u2objOF2tQ7JwkoSU
X-Gm-Gg: AZFdTZfoVCC4tVWTUOFLvQYz6+m/RyeZhVWJXHbhjLRMCIqvkFrM6emypCJEkEeWYiv
	hrnaxPioA0+k+E1lOeIsLMMwzHtyZnlXlp0INbiPCOZ8p+3LBohFn9pRiAxb8nL3C6dN6Ow1YYV
	M6VNtefeefoMdVTezToIflqrIi8J8qK78NL4K2LTMyOv3LrIcMkAQe6QMClQd+yKdCmes1Gei2O
	RCbmIe6NszBeumZy6+vwjjBPbj25xg5pQbNXHaJvPfF6iYuEn1h5XRzBfeYGHmFfsQ90BBiUEEg
	2VdhKH8hPtVKyDcISD/4dyon+Z/+ywak0QBR03BCJ50quLt9QWda0hvQcmf8Agrhup74+K5xceT
	11vaRBwLn2uRR4758Eccephijgov50i1W289FrMRwZ1yrp8UpImQx0zkrSAP8jXQf/mCQLxzwhL
	OzgFU3oEyfDU7T24b3GwVPiiFu/WbgyNfX9G7npowEcFE=
X-Received: by 2002:a05:7300:6d2c:b0:389:b54f:f1d6 with SMTP id 5a478bee46e88-389fc9a0b7dmr3452042eec.39.1797148537115;
        Sat, 12 Dec 2026 23:55:37 -0800 (PST)
X-Received: by 2002:a05:7300:6d2c:b0:389:b54f:f1d6 with SMTP id 5a478bee46e88-389fc9a0b7dmr3452012eec.39.1797148536635;
        Sat, 12 Dec 2026 23:55:36 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:36 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 09/14] arm64: dts: qcom: milos: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:36 +0800
Message-ID: <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX5B7Ez+OfZP4b
 UxK6UoGh6M65aTDL0uuklHT9zTIMOTUPeSEkwy6NE/WAv4gA8KYacR9eLJmg8w+CPou11He14Yg
 cfe+6l07vyAmWoZbTAtoI3/SyzCDNag=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1e4f79 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 8l_jSQratDXFMie7pLBFKQoZkSz9EaFj
X-Proofpoint-GUID: 8l_jSQratDXFMie7pLBFKQoZkSz9EaFj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX1xmD0PMaJsd8
 BB8OVNurEVWF/yYIolzZSAzUqdVPrSgb86tw+yHfEOvHvmwFvuQ3L/VoSQ4amaayk8y5FcAbMX6
 MU5JlxxJxcBmqW60COfkfC3Qm1FkG6lEH6YOzfKpNtz/MuSLBIRmBHFeV2R3LAZ9o/1tHG+zMAD
 zO7ucku09cdQrigFc0foWLej7Ca+UOWg5MJ0jEoFqcL6/VeQu4sOMGMPKuHeKnzvBXMw2SPgEK0
 O95KKdiR2JOyDGoZgF396xbMTed0mNf6nCbfqsM68CGmyNxCZMEYJ0bS0DymcY4ei6uWUftVCR2
 axdxXn9dxTI3+Fh7R5xX3tLFmyo6opSD10kH9o5PDRktWqYapKjeF4hVyQdoihC6FHj5ueLbpqp
 QEwNej7yAOROqNhXrL7cSSmdMo0Kg0GYcVhErtmo5U83osDZO5msoq0XVubZcMJUbOrmwFK66/m
 gPE+kKSnkS93IT1ShBA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: a6a2c01db720 ("arm64: dts: qcom: milos: Add fastrpc nodes")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/milos.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/milos.dtsi b/arch/arm64/boot/dts/qcom/milos.dtsi
index 216254b51903..f3cb97ffb024 100644
--- a/arch/arm64/boot/dts/qcom/milos.dtsi
+++ b/arch/arm64/boot/dts/qcom/milos.dtsi
@@ -3785,30 +3785,30 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x0c0c 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x0c0d 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x0c0e 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@15 {
+					compute-cb@f {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <15>;
+						reg = <0xf>;
 						iommus = <&apps_smmu 0x0c0f 0x0>;
 						dma-coherent;
 					};
-- 
2.43.0

