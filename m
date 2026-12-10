Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796871189;
	b=CzBHkmD/Ws2SaM+LFTsCQKrP/OR8siLdBqg3rl60ICSkEZJpeCescYCvjyxroWDkWmUo
	 iu//FK+dEU5y1Hdr4+lSEtwd1MGyjJbI8inFW0R8djry6smQWivBdJP27hqtw3NQH7Q7+
	 Z9nCHmKdK28SZ+TOpWFpNXC21NUBvsQ+/JrWxNYk8a9O58RPDb7L+WY+LpjCgCBWb4XnY
	 WvyBa+YGZAqIqI0kHXtrrMHcMee3rbpNnmBoU+hkHN3jZ7iFlmj6rzzX4nQ/RBPkR+BH5
	 v/S99tHOIYWssUGo1p0sKL6OGxrDQTEFcf3xQ9rZt4fDekBiPrgPojxFCd1lm4pVzWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871189;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HJaLfajozIZsvrZlW8dpKjmHki5kO+BOTAgES+brb6k=;
	b=m0tlzyDcMkI2WHs6TIpePhIo3GM6JLKQlY27C+XkkFLfLzPC/ePOmQJEUd7dwJw244RU
	 Z8q20+TLNvbpJH4cLag37mCaXS9PgF2BiYq9up0oK1Pc3Sid+vT1QhDUUPgfeGJJzxKRv
	 qEVx5ocYM69rX4lheo+u0fC6y58fB4ddsQoGT+eKwlT4oFyGaAReLFPA1LohldphB9mcT
	 oHdRBZdoYLBcxas37g3s56xrbTw9qWUovNjffHSsw6HvU+S0+BFS5mFpS0KXs1TZgH/H/
	 bXkrJisBHTgJODkYdEIC5+yQT+jckVh5sRSnGG7PlQDrg0NWl2RplbjEk9q0uTrvR9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOKTs52h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50080606A329;
	Thu, 10 Dec 2026 02:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOKTs52h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796871188;
	b=fMUaK2NeD4REwhHnv1gVTpR1efvzZvK+3euHEvWmwPcq+v3Vf7o9KuMuonImIAHlwam1
	 bwZpLYBMZuZeaGEC9Oi7efJfs5Lc5f6a6cs84gIHR0CmtC9RaPidL9n+nW1CQmQOQA3u8
	 6SDCRPsAyDGHSiAVsELVAK3NMFnQX5SYRSOitMPlZPIulPVmxcajPxw7O2ej7p7v6zT0q
	 YK735eAL1foslEpbySfiRqvVUm3Q4+OvTI1XAI47bA1wtpdmHBWIMngyi16BDRvvwrMge
	 mBovOvNeRSES4bjGNcnX28vN/IB9gdQIFgm8Rub6E4S45wViaBpJzfIrSZuCwk2Z6fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796871188;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HJaLfajozIZsvrZlW8dpKjmHki5kO+BOTAgES+brb6k=;
	b=EUbJFHjF5fLNVyrqYo6lCQKK7IYnaYxWisDHn1um2H1hucWFZnpm9DAE8NsfjcoEd7kc
	 JEupIV1ezcK/ODVHxHmL/9t5CHAUoC8RJl36OHOWLXisJUgQKIQd3bed7ZfARtlBzoKdj
	 Hu77U9kyg8RJZOddxxRensc+7duYbcZ6oGWXYU8itl+Bl3iVGJkpQ347+hSVJ8ibv5oKm
	 kGe5gHm6kARmePI8hJ9Dx89QpRvyZ6ScEg1m0II//Qf9Yu5E/hugCcmitrt9/JBOlkQE6
	 gWvPhqOuRwXi32ZbvJogf26vTaXgoW3faGElxoydWEfOj48B4j6jFAmaQ+dtDqWlk+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 669EC1F00936;
	Thu, 10 Dec 2026 02:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871188;
	bh=HJaLfajozIZsvrZlW8dpKjmHki5kO+BOTAgES+brb6k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bOKTs52hcCd2tWM4o62JzZPlFB5m+wHENf8kOhvLyshvyGy1EXm9mg4L9u0zb/nkw
	 gUDz4Wt1oaj6LFSoW6t0LLate8H/7aWdMGCozyAzjunt1u420IWinSmM1y0BV47VsF
	 dMlrpgis0YF3cC4h9h4jzy2xgQx7npUMLVbIxVvMlCfoQP/XCJvlBo2YtHtMI0lvCI
	 hNLzRTiDCN1X/Dg4A/B7g6wm0Bz37Gz1JmPyobnnmF9nce8u3nPsBvfDcN6IJePnU8
	 inlhwOMCCVTMo7Ek2aZZuYf3juEq7YbsXSFTzQcT0nctJDMBdkh2iJSKh3OlBhhJIm
	 6qpix91ZV5Lkg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E148151D34;
	Thu, 10 Dec 2026 02:53:07 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 03:53:07 +0100
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Document Motorola Moto G5S
 (montana)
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
Message-Id: <20261210-b4-montana-dts-v1-1-8a6069e1070b@proton.me>
References: <20261210-b4-montana-dts-v1-0-8a6069e1070b@proton.me>
In-Reply-To: <20261210-b4-montana-dts-v1-0-8a6069e1070b@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796871186; l=688;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=yaYJ5OMhus9ccgUpwBlSzzDjKa445d+0XU07jogVWm8=;
 b=WvxgQqwnWqqZ4LCuG27IKuK6ClsyDtE2s6Bw3jNuGnFFdCzBr2y71hkoOq/R/AXMn/LKHoBQI
 652D02LlPelB790GPSNAhvg5ahEVLrsbO+yJ0LV7AR3ds5ueKZg3mqq
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the motorola,montana compatible for the Motorola Moto G5S,
based on the MSM8937 SoC.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557c..d4d56e5a3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -295,6 +295,7 @@ properties:
 
       - items:
           - enum:
+              - motorola,montana
               - xiaomi,land
           - const: qcom,msm8937
 

-- 
2.56.1


