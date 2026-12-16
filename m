Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407317;
	b=zEeXfvRevSm/KVnlFN5iql0uDKbr39msEFvPtzMf1XTo/KHitEY+ciPK+0cClZ4T8siQ
	 heD8XMiduUsmGnBPDhSYcokqNFv5KYbD/0qBcDqbARq7ia0yaS5SD541qX8G3knV+asMk
	 khqiolyI0kLx5L3BqBpTjD6Rk46lYVA9rp5QNzzhMUOdWLmAHrg3L0Rw+5Ipw+jYUOdbv
	 AHmkF9xCX0NJYijTME91KAlgvfOvyDPrFieRfSIDXCQnQYX6rdvJAuHl062Ko55ag2JZi
	 wO5GCDk6rvMmOwt0ua5OM8UqWNdzhmDHdo2tGz/U8duX/mJqGgfgh4EKzzGYLB/yM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZRjjIfMDE=;
	b=LH6DWHpv/kdXC4AswlbgXrNP/Vk6fd0A4yQUfTG68TlD/yRll+FEikQqM/UVKShIOAqO
	 9QHRlQzPfggK47iPl30nEeHZbledXP366nz+dx2tJZFevd8Lxj9hHpQj0hNUchhv2OyxR
	 3B5LXefMFVFTBuj1zN69uAijqLg6EQYG188yef/bQxbhMUYSYn0RZ7/+r+dHqC1sVowe/
	 3F0PISxxPYJ9cg3QW22cTZXIkgA6CA/x349EWh24PRG2pWkCJ8RLPkpi6NHMDf7ej64Tv
	 V1hGSlMhVzId6lquISeXAYa9tEu9d6ZKMALhHxYbQYPwoKehDhtrreZr5JwgkdovXWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SDqzN0M6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZKdeI048;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2037E606A32C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2037E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SDqzN0M6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZKdeI048
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rWSx106094
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZ
	RjjIfMDE=; b=SDqzN0M6C59hwEXlo53ORzj37bf8y3XM9OhhbGzMsjrryRyAEE1
	od+9SaDed/7YkaNHsT4IdRJ50zdLIQKaN1DR+7UX5BAwyNPQM++Guztywf2D0QOG
	DPGE/Q/YWt9nq/5Do7Au7mYt7GdHfrTiT5en8fpI9qgulecchKNtlf/sIqj8rSZv
	zw4gdkvUN1f9d+pyc5sLO5lpQvPGlGTxwQAlXg/MRA4SPimdPM4dpWJwzrSE6OgF
	/VHg+ipgQ7EhABGslDGgx+OzMluOSEoJ4lubjaLiH5BpdkXa7iwhzHm4IqbkD3+b
	GzyCl2rHGTrPJvvGMWuefwjYWzaG93OlGzA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1rehr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:35 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b406934d8fso362051a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407315; x=1798012115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZRjjIfMDE=;
        b=ZKdeI048n9HG9jNNlrDH0uK31C4wTki5DVom0sOhnueRwI7gYCv0tGWtaO0EiyZxAd
         /+zBcmUmOwnOVEnvRcQai5FfC67ADsJFP68pjJqaMWpbxp/Yctkn1IgCo/Qvkv6a/TIx
         xo7R8aekax1OL4PYGOk/XUFUOg9pCkQlcdOioyfjpRlkgsEEnkbFA59HIhcfl2kJDAiF
         0vkYbT/xPaWhzHlEyMGuhb0c+jFzBh6jxupiBe+4QD839L1sSZ/O3hNrKZBZOV+v1gzD
         QJFuWPTk+8ZKconvM6AF40g5U/NFovFxAjr41WAvkL+szt4SdfOc1t80wVNKuX1hJXlL
         Woog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407315; x=1798012115;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0T1viJeatUWMyd1XXlw71Sk3Sc1nib9InZRjjIfMDE=;
        b=th1vT5NeLWciR5Igj+CPCbo51t19bdbx+NL4iCrBeBlDOktS59jmZfYT3S1eqDHsuj
         Pr9xA9FlllybQfMRVqMTQpJiZnmWUoR+7PWNWpUgu60fxzGgHwKByARdExgry2CnDLHQ
         MXByI5R8p/atYougyvxtxyt53D8FuSZXn2yseQ+Y+ke2GeNyLi7Emjz/Rn2fgFnd3QhC
         laHLY4E/tGfkwjgtQwaRfQMhSkU8QToPCTCILhYd3CCry1WvjZA3tNN3AgTkdGEQb+mA
         2Tg5GENRC9l3aWymMcVmWgKRSqK2s4UrcxUtGDzXxEPHxA2TuTEq9DHjhkNu/xu/Bqie
         CegA==
X-Forwarded-Encrypted: i=1; AL+hErG8bJWxVxl8KsGl2MEkF+b++Ccjcj0LjoYgr1IOOpQl+OwSMZANBZ7hkhxiWONBxIneiTsanC4p/y1R@vger.kernel.org
X-Gm-Message-State: AB4q+uHFgi7kk+7EbB2IGqZj82mh11trs8hTdX0oXV00AN86Cp/aVBbf
	cI+ml9nOH4S15bAf4dqbIhgVrTurgmTRbEWrRDf3WaZetQPvztZi8nWl2+UIMCsrPPmbhoAUd1t
	pH+4wa/ng2Rf1bd4XNdHvmzQCuGphEyHTtUGHDsEbi1T/qhNgJiIhkViTokzurGPY4kx1aodW
X-Gm-Gg: AZFdTZcvQgxar+OarfT79Owbct7GXebRYlWDsISr7lyU/S/6/xVpsK+uqWhbu7ENQK0
	ijebV7gmwCdprV0o2EihuA0RFCr8ar+5SSVCHt/388hbLl9syzGN49HbRDimIg7Meb0d1YRAE4N
	V1NHJjWk+koUH2uKjPL66egqq2DruPaKgrmrxLzLNug93bZFizmelM1Q8Tv7T9ViqMxh3YZCMgi
	CkrbucUeOP+4aQyvdg5mhHzO1qCXl6b2+GaLvDhxGSZ0BipPbmtnHgos40FSK3GrhSJEPn1KzJq
	vGYjbOZ03BsPDJjhhVr1tmyPcPXI1n/wYMHtXceCeIwhhX2srV75l1fryEXP+qf62Fy+LQ9OsCY
	V+9kyurqigHkX1J2D10WinhqSRJ5VnE2JSRDYIDcE6zvZDXWEXIHSm9S0odLbP/6rkcoVSHQma5
	3patqwJ3+DiaiIgEcveFtyP2hOYyYuKkPUVhTfT4ttilb5yI6sybOE0B2B9wM27rLkCmucUVmux
	q/9tw==
X-Received: by 2002:a17:90b:3b4e:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b945eba278mr2750839a91.2.1797407314782;
        Tue, 15 Dec 2026 23:48:34 -0800 (PST)
X-Received: by 2002:a17:90b:3b4e:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b945eba278mr2750809a91.2.1797407314186;
        Tue, 15 Dec 2026 23:48:34 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm1905314a91.10.2026.12.15.23.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:33 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible for Monaco SA7255P
Date: Wed, 16 Dec 2026 13:18:24 +0530
Message-Id: <3f3ac7b7b5fc2c1b096ef5670e7d2f61eabd6d82.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX+PHX4IERULs9
 lgMl8ifUfS7jslA0B8FV9lpABbbyIXA8SAGUyrDIVyPKyCdhEvOrm/ojYrkMiwvwgNRFcEP0NhS
 08BXaRgWIE6xvuNoaGFHwuzH9bgQbJmZMLESDjpRpmPsIUNds6S7RjANICCSHYI8PEcgLWmxFxF
 /M2SG8gAYGPpcIf+se8TGXRwogLrTWDyu+tL01LqLNOoxb9Inrum6S0Osi4uQvta5AYkWj4CjO8
 lX/g9VJWnJvkr5Ce3AUwfRc/ctqByLqeITMqDBZ2eA2KXjUny987ZiWJ8/4+8P36o3aOVxgu9t3
 1j4oxR5wyD37RxvKb8eYHbLn4VBw2vMabqjn95nS4BMqeUEDOnu6wuwLZlR8e3I5t6fBUO+fZzV
 7rV77cc85YJ3OPCy7SlrVwSg0uoeQT94PpuvVQU6SJ2skC0TGE9pR2ZIHWDjugmLhXTamLfMoqe
 QtvFXBNIl4vv2YF70gg==
X-Proofpoint-ORIG-GUID: 8ootzUYiSIwEZxLxHgTG-uvW_FAucNgc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX7+zImDu+GAbx
 TVw3LZDpxo8ijZJXgCJej3imAOUAhEvrIH3iOKL22YUr82gp4YIIQxm3Mjh1aU/erRwnPxP73Ba
 KDpCzd6JIVivKiNFk9qplhuOdANiEEY=
X-Proofpoint-GUID: 8ootzUYiSIwEZxLxHgTG-uvW_FAucNgc
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b224253 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YvjAK0eWqcKgnAGB_1UA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add compatible for SA7255P QUP GENI I2C controller, which is
compatible with SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
index 4b2acddc23b1..b0ddbc2b2ac4 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
@@ -15,6 +15,7 @@ properties:
       - const: qcom,sa8255p-geni-i2c
       - items:
           - enum:
+              - qcom,sa7255p-geni-i2c
               - qcom,sa8787p-geni-i2c
               - qcom,sa8797p-geni-i2c
           - const: qcom,sa8255p-geni-i2c

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

