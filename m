Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501127;
	b=Q/sXIW5zpTzIv9843N0XKr1uM4RtJ2A5kQTdgVR2ZI4hQjs2FNU7CafyHCagVfDYtYSZ
	 qKsEM/Jr7C35A0ZyVcv2lUogzhh+P83EH9eEECj2R2P/5MruIOWwpq/VmL6bPx1o1rqDY
	 t+qsaVxYQarAfQpaGQOxUCuB8uwiiDNsmsRmnax566zoxNyHENYOCn7lViwBnzAYpej4X
	 Np7pEnLXtC2Gh8hWpn/dHI35nTcBiGGZe+Fz9o6+RXpPKpoJxr67T3MHe4tL2qt6lZNdO
	 K4TMkJo6gmDsdYbk4XDiA/7IFhYMjk6LSw2ZoO0vsSvzXS3L+bALnm/tyTP1lRbt1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=r7hDGKCoFPHKW54TsrvxMJpBHyA2s6ruzo1tvSD44bo=;
	b=R3MnQTqH0g/9CGrT50CwFHSR9IHM27FnSbKAb51mCmkgLOwii/aUZRiaH6CljTtoXSFd
	 rgDTS9TPwMOAB0OItD5foqA2lbpF5+6ApNXGfIJKcmz35t7PXGGKybrb/CeZPR41zaoTK
	 rJCvwhIVlPI3wTyiD9xEAlbKrLTHdkF+D9EHKiQODFx3DafqxqcRcK8/nO11eeWZfJWN4
	 21jLQyXD6RvhIdtwI8RSkYr0MOmf2YoNl+ZOd1oF1Y2hQPjJ9kV4v/xotLTvy3XNXLKP5
	 pBaV3sRp5z9+xq2q1OD+zECjieLIZ++PtfzAaVhPhsF3c99/rN1+ilULqGFhFa1dudA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A66EVu9r;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CD5606A681
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5CD5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A66EVu9r
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so5448545e9.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501125; x=1798105925; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r7hDGKCoFPHKW54TsrvxMJpBHyA2s6ruzo1tvSD44bo=;
        b=A66EVu9r016kLNqk2nY+qEsa7ecJJGa65NJCT93Qkvaglb3YiCuphbgiq3DPkIMNEl
         AnRR1pNseSYeKMHbyBnStbzIs66enQgjq24IsoHtPcfGTUxCky2KMJGBJa9nAtaVgRoP
         AhtpKi85hIlvpsIaWCl9q2EJQ/B7GnzgPskWYZbTXjg/9eXdmQZ2CCw/bm/KOMu91oQU
         p3Ct2MCQU6MhtDiqzK+5gPqe1vGSQsNYaihr7E6cErl5ETXQ2Kx2Ek1vmIN4DQr8YrlF
         gO3Psx6Ky7kPRkiyBkbVC+T+4whbV9fsCSRUWrVHstUHeH/G+zkb+Ndx9RIEWdN2sUio
         zF1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501125; x=1798105925;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r7hDGKCoFPHKW54TsrvxMJpBHyA2s6ruzo1tvSD44bo=;
        b=P/M+JADCcEYGp7PQ9Injqzidaidqx6wz5mbjnQury9BGUazyP7LI3iJry4EYwA4cZz
         ulIho0uw1FohPSCyjcmuHUww/dvMABxK6js2tEqSoKCqpMbb0i7UfeKTH5Y1wNeYfXaD
         i+aX0fMFDw6wUKVpC3346xtraeuKEC0rVyLe8FHUX55lB+kPe4kL82UxY6ZDgQF6IMJs
         k/+jWEArGwq84L4TQ8fqe4rGNcuIUhQ8Zv9Q4G7SZnFe+l/92y/KiFlxcF/tv14h1dIP
         d/TXno9ovPXGNUoXJj0/e1pC9WktbKdeXZwbIp7XeYrPx5eE3X4nfmEDrmS9SyHHc07j
         Hrxg==
X-Forwarded-Encrypted: i=1; AL+hErHyYsQHKv6zyKqGc3+zwXDd1IrcCW2ACShrYrXLfI1ipR5Y0wasZC4rRDRcJQFx4s8iB++2RrlMKGkp@vger.kernel.org
X-Gm-Message-State: AB4q+uFB6nKKAJfsY3mndH9e8K7awsH2qiOJKghfZTli4X4b+PdExDSa
	+YjMjyEy93LV71ftyJTqnTWvpgW9INpa8JC97g+e/cLDrzS+iKkVebNamjWdKATZMhc=
X-Gm-Gg: AZFdTZfipkpWPuwfUuxPyiUkshOikaoOh5AA+nKx7YBtK3saEpUN87XPWg6qOxxeR/i
	CT6IYIH4tNFbU+T6df+q+PEiUkCHnvNXbA2oB6YGHfA4RcIMHYi8gEt7L2jAwm6W1HqqUhWvVF3
	CwclhaGcHQPyOBRfbqik4Tc8etn5eqAD6eHonzJ4bz6p1QuRbedvm8ExIAiaJCU1YayglYu93Di
	oZHVtiBE8okiMKlRE6k2yYI1y8Kk66a5DZhc/2JnIOLmXQ5USk/DBZLeyI55mB8afbPz57R0yEq
	k6OEL1twiLjwyLTZ9WzpOFzDghtvqoULK9WQGpAQQtBSvwRZ4weO93WxtDtUT+lg7zqirSe/iP5
	JPlj9XsMa7WP0OIhqqtCEEVPnwZgDWA1IyMtNgJCV15LxcfU+ZM3r1HQEMtTC9B6EHYvl4jP3vu
	rmYDqypxstyqwoB+DCNcymyKEiN+BVmGcZrirOtoTp9oKU7OPW1rpQ8ZA8Xqu7n8tdP4i9nDhfg
	xmrecHeTXBRBQtlRWPtBkPeXf6NMc+qlvbGCGg0yR0sEzvV2Y5+ny8A+azoU4OqEwbFoYAH8Pfw
	edYUayrxPI2HVFNCbcVLOy1kpSsx7gqTM2ngYuC+u8W/CXy6FV5DZNTGKoCprnDJGTXD36Y=
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bd9e0b4b5emr18939025e9.18.1797501124783;
        Thu, 17 Dec 2026 01:52:04 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm207390805e9.3.2026.12.17.01.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:52:04 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:52:02 +0100
Subject: [PATCH v2] arm64: dts: qcom: sm8650-valve-deckard: add
 chassis-type property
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
Message-Id: <20261217-topic-sm8650-deckard-chassis-type-v2-1-22f0cb98fc35@linaro.org>
X-B4-Tracking: v=1; b=H4sIAMGwI2sC/5WOTQ6CMBBGr0K6dgytQIsr72FYtDDC+ENJpxIJ4
 e4CnsDlS16+982CMRCyOCezCDgSk+9XUIdE1J3tWwRqVhYqVUVaqgyiH6gGfpkiT6HB+mFDA6v
 KTAxxGhC0Ohnjcq1RWrHuDAFv9Nkb1+rH/HZ3rOM2vBkdcfRh2k+McvP+6Y0SJNjcaFXqsnQuu
 zypt8EffWhFtSzLF0lZbAnlAAAA
X-Change-ID: 20260924-topic-sm8650-deckard-chassis-type-72388b577e1a
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Abel Vesa <abelvesa@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1651;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Uc6+6Mml8yeK1S5ZdhccR00gJ+FY5CR4719UP6yFa3w=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI7DDwB11ZG4RjaohmH9zh4fQXCd633fl1MFDXbbC
 ikFzYDOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOwwwAKCRB33NvayMhJ0QMlD/
 0QT+5eqamaR5xUulHqlHNzUvEco6rISB6c2lKfG4HMJv9dA3hb35MvCN5FOrYicqnXXOSA1asWuuw7
 pSCJ236wfZnWRScQRDKoWyJzyVoBX40ujbEMkX+6DI4cK3f2wTmA7pJ78wYn9gmsB5/Qv7B9rAxc2j
 b9uGxgrpy5WefgZoc+cGLeDiKZVmIjkVVoxv9U9kd9eu28d2x4R79MvamMNt17HTHywiLnG7Z2DoTt
 QqEYhVLckUq1RYtmu+BeLjzdL/dxetCwzFYlkLjPNcqrpVddb4pUBB8clW3bYwN3+B7xbeBvqH5qwc
 LdPO6XsqySkBYNQH8LkA0Bs4q7Y3O82HUBJKKThUE+decccjo+ptYJboHNoJYDGhnICfn4aPU+h+ST
 QBDHLBK8hfGK7G040yzRIYz60YDRoPTL6O85gjrLBBDEQ8L0pN2BgFwvo2tnRjJSEFLSicziHLpy4K
 VZUHzpx6INXjhoiYf0BHjzc4y3U7lqrmpOPlJ2hPAL4zwmm77rjqxnbqysj1EjCGJv1xuumprr+oxQ
 3W+eFaFK/UHPsFYUlX5v6wP/xJ7RDecp9D14W43ZqJin2qM+oQ35dhEVVWqXTYxgp/n7Mr2PyEwWUr
 wtDleCQkAs2Kqufm3jT4swOQYU+kTJv+ftndyCsALEl2M99OUQ1e7TSJXZOg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Set the chassis-type property to "headset" following acceptance in
the Device Tree specification [1] and dt-schema meta-schema [2].

[1] https://github.com/devicetree-org/devicetree-specification/pull/87
[2] https://github.com/devicetree-org/dt-schema/pull/211

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v2:
- Rebased on current next
- Link to v1: https://patch.msgid.link/20260924-topic-sm8650-deckard-chassis-type-v1-1-a58729799bb4@linaro.org

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
---
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index 789da3ad2d6c..8bf1fbc4c407 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -42,6 +42,7 @@
 / {
 	model = "Valve Deckard";
 	compatible = "valve,deckard", "qcom,sm8650";
+	chassis-type = "headset";
 
 	aliases {
 		serial0 = &uart15;

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20260924-topic-sm8650-deckard-chassis-type-72388b577e1a

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

