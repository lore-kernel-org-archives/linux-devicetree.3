Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796705949;
	b=lwCak+eokaVI9e/fCdwamXTnMlmTIjcw8cGUhAhWKQoJ72zbSkfqrUvzZHgedpgNtLMO
	 MN4AM6MIVTE0yYzmvgS+IjIvyhQmNe8lSHcviCl4kLP6qhlCSf2yUx+tHI2Z2y5R4MnIz
	 l9EVw878BRoAt/mUtxuK8N1FqiFASjgKxARUnD9YMezsGnZr2psnbwxGetcbo2vatwaSU
	 wiC/DO9dNUb+noXLlVX69+WZ/db3XyJyT+Cnf1Lg9DbAzwhR/5mBn2emlWAMkaateFPCx
	 I2/yGcHPW92cbM4IDlYts0/jforcs/36SHaZ/dJOViYpyc7KIYzIi5fObM6RJnJ0dWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705949;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=mMxyMikXVXKN3C/VqErYrrWm6LCg3FrPq9mGYZ7uN7o=;
	b=VuDb+o19ChHIND2YmMryexpD72uRV0mfBoQRnw0umAd2yOrl43/spvaAJdneuhcWObug
	 6wVfvvwxswnf1IeUd8ONk1akkrijzgeNzYZJFh3MfgXrH7JiOjvq0TE3F6R6SKLkfP6lf
	 fFC7EiyS37YqvKV3XHglRcFse4S3be8RoUcw939m+Qddl2dRYZvoU5eyiuRTjoHcY+Dka
	 OzVpDlWhVEtHv3iBQ/fA7UYHlABvNK8qSZUldMrI2o9+uMolEHq6gRy0W2iYwZ1cBONXx
	 mPPWn21nQt0oyYQnfHjHlznEgWrlE97YiVpAPNZAri75+ez/TKEclZd6Ui3PjWXBNVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3iMg503;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E409606A31D;
	Tue,  8 Dec 2026 04:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3iMg503
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796705949;
	b=xg5jTi9fmiHqpjA1Y8gf9tuTWUUl49RlJW2PV5Fw0s2sXL+gX8pyageVkI+t1zkQ3O/L
	 Wv0grU+9CuMwh9e4RLzxPOyNjs1LYiWzZsHNnA71rSTtFUM2F0fON0kMUn6o5hLbt5J2A
	 Vnd+DOMXtDSsy143A7GNj/802m6Y46LcOKD9NJ9O/pA7iCe7wEh0DoBnzglAbwP7AbHyM
	 IbJJXtuO/AaBWoXoL0P4Ez4ZiXCg9kyc2QEwMEolNK4fo1tDiAJ1/T7r+Zfcv5A6KFVl8
	 qTm6xxjPEl0Ji8dQxBht2MvzRxlCi+9RlkYNtbd6pKgB25ZBihhFhmoD5qmjmmpjclQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796705949;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mMxyMikXVXKN3C/VqErYrrWm6LCg3FrPq9mGYZ7uN7o=;
	b=hAwGlFjMUzSqxshFZUnaAHOs27KKpKqxd/OCyrhmM8LoRyUkOcRcgy5k5EisGj2YMuJQ
	 pxie/iDvxSoBaMAwTBJbnmRJABSGH2ECwScKNsSoF4r9N6JiERqvE+a1T8nwYHZC/3QVL
	 pQ2FMgQpsUbTK3BdSib5v45GX/oM2jKPwDh2OxaZ0hFUCOq2gZpY3P1J5BY4gbgfK90Bu
	 dpcN6r2/Q6GMAESgZOFeLW/4wjdwXVx/mjpgDWyskYhTdwN1d8Es1F2B4utDd/LKoviiV
	 dB5bJ+etpdnty63WXF9/+1kYrBn0GRVyeOewGbN2N5vjCN4bbMa8Z4/zDMCTbV9e3hQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 96D081F0092B;
	Tue,  8 Dec 2026 04:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796705949;
	bh=mMxyMikXVXKN3C/VqErYrrWm6LCg3FrPq9mGYZ7uN7o=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=X3iMg5032pwPr0tglpyhfQaq30sfa+migifuWJewCEczusLgNyNHwFB0LRkZbfE84
	 xNaqt7aK4RI9yuVhyWFmSFN8n87gazNAZ9TTOwgi/q+15pE2hu5HQdw5FjL4sZVxth
	 QenDIc190flMbFZeLyZU9UiG7SgJH3oKNLoqDtZ95BKc1kIrh1b8g5oNmMsn/Vdwf1
	 +iceytkxbWFbwha8e4C1c+wf/vxci1qxYvILa66gS1e18JsfMf+nYYOyAoXyRoWS5K
	 06XcSuiNCOpnejiKeHOC2y40jh6CEHv6kYa4gmPkOvRhEO5WOO87TEjUCgGgC/J3k8
	 zNHaAbJX/sNqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1981251123;
	Tue,  8 Dec 2026 04:59:08 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Subject: [PATCH v2 0/2] IPQ5018: Swap clock assignments of the MDIO
 controllers
Date: Tue, 08 Dec 2026 08:58:58 +0400
Message-Id: <20261208-ipq5018-mdio-swap-v2-0-04e695bff013@outlook.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/0XMsQ6CMBCA4VchN3vkrqS1OvEexqGxB9wAxdagC
 eHdbVwcv+H/dyiSVQpcmx2ybFo0LRXm1MBjCssoqLEaDBnHhjzq+rTEHueoCcs7rGgtO8sUL50
 EqN2aZdDP73m7Vw85zfiasoT/idmwtZ64dUznjpAxhk1jH8vYaoHj+AJZM0dFmgAAAA==
X-Change-ID: 20261208-ipq5018-mdio-swap-5516510d93ea
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 George Moussalem <george.moussalem@outlook.com>, 
 Jie Luo <jie.luo@oss.qualcomm.com>
Cc: =?utf-8?q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796705946; l=1433;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=PT5koYiSOEpcDpb4SKfqY2uq9tKWBOXEdWyMT6G/J3c=;
 b=tWOM6UXYkD2XFr340nkbk8K/r7ux9PIrsujbWpGDQ8QIW8gqnhbfAozaGO/I3cuAQ0/nx843W
 3bosUYGA4H0CLMQ1eULPuc0OOYdYSMYtJAuc4fDgQuyq+9HC4SLjlZk
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com

The clock assignments for the MDIO controllers on IPQ5018 are reversed.
This series corrects the clock definitions and updates the node labels
to match the hardware layout.

Testing on an IPQ5018 board showed that the controller at 0x88000 uses
GCC_MDIO1_AHB_CLK, while the controller at 0x90000 uses
GCC_MDIO0_AHB_CLK.

The series first swaps the clock assignments, then aligns the mdio0 and
mdio1 node labels and the RDP432-C2 board reference with the corrected
hardware mapping.

---
Changes in v2:
- Revert the changes made to the hardware registers directly in the GCC
  and swap the clock assignments in the SoC device tree instead as per
  Jie Luo's suggestion to match the actual hardware mapping.
- Added commit to swap the mdio0 and mdio1 node labels in the SoC device
  tree to match the clock assignments.

Signed-off-by: George Moussalem <george.moussalem@outlook.com>

---
George Moussalem (2):
      arm64: dts: qcom: ipq5018: fix clock assignments of the MDIO controllers
      arm64: dts: qcom: ipq5018: swap labels for mdio0 and mdio1

 arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts | 2 +-
 arch/arm64/boot/dts/qcom/ipq5018.dtsi          | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-ipq5018-mdio-swap-5516510d93ea

Best regards,
-- 
George Moussalem <george.moussalem@outlook.com>


