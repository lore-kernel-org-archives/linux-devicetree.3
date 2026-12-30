Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621499;
	b=p4eu6NYQsMhVvOUGhBDU5lsfRR1+ADqsR+D+uLTvkMGmmxz3GADYtOw3PgmN0ZaJhzaL
	 spr4GoJ0gln8KeGeClMlMJZqOcWnAkJ16NKRZP4mG46/y5Vz6n7c+gDtt3uVa3v7DD/VT
	 SH5EdvIgwpnxAebIdce9KyggkQYwAXuYtHSYPCeZ/mz0gLIFmTIWQ0tHRJGTzfVOJBElP
	 gPggXaUxiVXift0soCSxazl/PGs+vJYWxS0WQcOPSsnglF9ZVCQnIcayfYcY1X+kWoGqj
	 KCvx6tVHXZoJrbDGkMCDtDpEe8qfwvPrxHJffBHOGRwAD2gsEqegMRjogRWAi8YL/qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621499;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=Rbv90OId/8tXRXepgIdbmA+Gpew0Ncp0C8X2fw3Gm1s=;
	b=ARzZt9qP4UJQW9LYHEdXz3ZT9w0Iz4GrS+CSsY3ggXXEz8MY50/bErRm0xecnQgHQXrn
	 XhHX5lk7ZWznqEx5RkHIxv8I/bHUqbbK94zTAbjCCPYqZNvBGOGy5OjdzSEbNQAeMv2br
	 FImU82E6QyZ5gGJwOdrwbJ4v8oUobV/WoWRctlLspEpS9JpvjgX/U6Glj6D3g4rNBvByP
	 zxBaYhAafB6Lwj/jFTkCY2x0av2ZtBYCsVg0MZJT3JWxtJrYhJxCJj2VMGEhRs6BoyoJH
	 7pxVuYQ9iXF490LwFV/Eg468PdAxdrjdzSOuxw6/G4TkYbOYKIM1Lqm9HOz29sg010Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195FE606A31F;
	Wed, 30 Dec 2026 09:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1798621462t55eace8a
X-QQ-Originating-IP: B+humeKE2Zg0eCdZDzsKTD+7PNHOz0+4w/NqnCyZb9s=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 17:04:15 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14594676809207134181
EX-QQ-RecipientCnt: 12
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 17:04:14 +0800
Subject: [PATCH] arm64: dts: qcom: sc8280xp: Fix the secondary USB HS PHY
 reset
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
Message-Id: <20261230-sc8280xp-usb-hsphy-reset-v1-1-f2a4d48683bb@radxa.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTtJGSmCVzEupB3ouICmAwZDu
 DtVlm/x/wbKSVjhXmyQ+CMq05hRXgpw4TUOjOKzgQzVJV0NqmuoMWvERTsMGsMXEyvP6N3NGlu
 1ZL2FnMfEvaz/9eN5WpfuzW7+/WDfD7RPlqZ8AAAA
X-Change-ID: 20261230-sc8280xp-usb-hsphy-reset-dc75054925d5
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Johan Hovold <johan+linaro@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, dragon@radxa.com, 
 Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1316; i=sophon@radxa.com;
 h=from:subject:message-id; bh=ojxTwFZPl5txJffM7ZrEo1t3zKzrHIntt/Gg0fCXMPg=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmJwXMde90Ch7h1p7LVcAb4Kge/Wrz3jt7/rbpnNMU2
 Da/Jqm9o5SFQYyLQVZMkUUhnmEue2XutadipXowc1iZQIYwcHEKwETOL2T4K7Lm28S/nY/Ck90f
 1is4zFshuTgu+oTFn9m57Lw9B2xUzzP8ZnPQ01+d3lFp+kW4a6XOnvbNtUV/P3EaHpfeJrOJ93Q
 0MwA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NvWYEgjCCjcVfqNKr0h2G2u4ktZgjaE5hBxuGXkqXhtQcLtYgjLgyPX6
	XLER0xSWrZ2jPEbTb2ZIvkl+94yJcQ7QvFBcxfuEc1xN9gRRMYqqwRP9gLvRIH0xqoDdKJQ
	6CxWE0bC3YrXDVS9jDJgE22EPLADG3cUdLu9lwwNogtcgrDTWAQZ/80ZAM2KsSkvZ69HgFh
	rOGiQrPVsBXZDxgBxWHMjy0NiiFGGUYVGQ3XNDEtBFhLU3Hwv6CJvY08YkfFTgqLggvOpyB
	wYFy4MzXFIfYUaxAYg+qJ+jBYWlRjWF8U1WZfDF7xi2JPypXlltQcaDOwy13OtyG9ISkSQS
	VsNtfpRAt8EWFA6C0/rhE5sftB6xLE5bH+VQP64gOP880L0EZlC9Yro3rkxcbdPLP6pAUzi
	l5dCOeZRmtXd3otm8ehrdXFrNGRdYuzKjKpT1V95suQBnKj7UgHbAXoyUqVjdC1303VzZ+M
	Ssc6+q800cxkXzzgKhAftKbMrySg+YcJQc+LkFJHN+N1k/sApR/GA0oktOidn/rJfsyTrD+
	rSBwGFGcxKdpEG4BJF9iBji8BTjaetthyMxKOQqlPzyAVLshisJh6kq932mVTFzNogKVsBQ
	8fifiEDp1U5bHhuuU/d77rc7sLhaeDupjUY37QlLSVcR6Sin7bJBOQ73frWOeUz+sBr8/tv
	spG4BKKUgRPfDipAcG7Twf3H9KkZXhSlcQ0KyDQjTc1Bd2UzDh8vKG1sK+TIlWak+Aokkb1
	esbSNzvz/HaIO4G1xWv6afbSepcZp62j62Cs+xfkjvTQ8pdTesyVITAetNHonYn4pOIDYBw
	APfXwB6AO/MNRMwM3YGdYhWlNQENU3a6Ls1uz9utNo8YP/QUXFIIv60J+9GB6S9OfTy3A/7
	X29YKlIEfdY/geXk969hu4EH+VtkA8xcU3wdsP3w+nYaSp48iohAhl7GI8glxp+BWoldDlU
	ZKysaLnqHU5WqZgZKHhc0HBS63Wb5G0zU5UXG0PUHbWeAbdM1rxN4qEPGG6HHzK9e0Cb/lE
	3b7CaiMLgYSsWUfcQz
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

On the Radxa Dragon Q8B, the secondary DWC3 controller fails to
resume from suspend-to-idle in device mode. DCTL.CSFTRST stays set
and the resume callback returns -ETIMEDOUT.

The firmware resets the secondary HS PHY using GCC_USB2_PHY_SEC_BCR
at offset 0x5002c. GCC_QUSB2PHY_SEC_BCR at 0x12004 controls a
different reset line.

Use the same reset as the firmware. With only this change the
controller completes the soft reset and resumes successfully.

Fixes: 152d1faf1e2f ("arm64: dts: qcom: add SC8280XP platform")
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..170a1c9e1a3c 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -3784,7 +3784,7 @@ usb_1_hsphy: phy@8902000 {
 			clocks = <&rpmhcc RPMH_CXO_CLK>;
 			clock-names = "ref";
 
-			resets = <&gcc GCC_QUSB2PHY_SEC_BCR>;
+			resets = <&gcc GCC_USB2_PHY_SEC_BCR>;
 
 			status = "disabled";
 		};

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-sc8280xp-usb-hsphy-reset-dc75054925d5

Best regards,
--  
Xilin Wu <sophon@radxa.com>

