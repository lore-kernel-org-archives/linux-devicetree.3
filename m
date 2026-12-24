Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119853;
	b=0d5b+OR1WHawhoJTnC+nXzURtS24A6Eow6c4FllyhKSxm0/mxPM94M80cjmyakw8BBDR
	 aDd89X2gLExhR6GKzkxGT3yORd/AErf9HVLHEFXpdjjpaKNqzR0U7ilbITgKp+dFXRy7i
	 OhsSZFAawFoaUJ9cn4Wf8hvTGQVusyhuhPvXWZzbuEA3FO9aZu1eryDJtTDnU7txTWgCU
	 s72UQcNRok9q0u6g4If/capj1jK/I1kHs6ND2xgTgbtEDntCPQhwepg4A8uRG5VUD3uVE
	 qNJHFSzB4r8hZocOORkYGTd9xYARZUzhmeZ0ug8YAQralvkvz4A2FbOrcP5C7c4f/HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=EgqnQVnpSePHG+JF3kfvqO7amPV/nW2BRzRk0T2b6lc=;
	b=YrTkmOczjjyX9h3mlCGodfm9TJSe0vxKyCOGRctCcH3QuvaJPxQffx5DbV8gBYKYm4aK
	 l4NYn11xkEnsjMB2AoOQ/Q6a/Xpz2Ju5jBZOHFQH9iCDbQC09pxABLBKtXLdDxYsItPHk
	 8b5llhhEPsuhL65MK6pQjCbxIH/fnyRjF+3sf2JicACDdaDeT1Aeu/RTJUBFnIaEjIPRs
	 IMFG8Zognbs6PGWZkRKiON+vuhIe37AnxV0uKb1ry5OWhwS6cXBKYBes6NX3HepEhBZs5
	 /SJZChwNDJ058c3GOE9cI/q4+Vt7LlcJfC+RwXLPYCaAYabuH3mbJ2oJ1uG6x13w4Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=Terf9jTV;
	arc=none smtp.remote-ip=212.77.101.12
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B49606A324
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B49606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=Terf9jTV
Received: (wp-smtpd smtp.wp.pl 18465 invoked from network); 24 Dec 2026 14:44:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1798119844; bh=EgqnQVnpSePHG+JF3kfvqO7amPV/nW2BRzRk0T2b6lc=;
          h=From:To:Cc:Subject;
          b=Terf9jTV4k5LIyWmO5zywkyUMh4Nw3QE7ohtAyzDigRku090AdoVXCDUqghKaLgGi
           QNkR6FPUogIldwPqifT0jCcrcbw49v059HxqiLwz34r2PpVIwdIkPUEOVGXoHXxNVH
           Je1/esHMGdKCcnEDXvnmAAY8z2NGAoB/BCwGtSJJcI+y1sek1380qrxd3IFCZ9ik5i
           IsOzqF6Z77tWjWSch43PWYoO9PFn1yVm4tqgTs5orYHnDBdmPkM5aJVd+XgBAAL75N
           hKJTIXmHUa9t+lNRaWHJh78XV+PzoeQub3tpq/yVTRm14hEddMuTPTzh/G+9TmD1c6
           eQTqnC55keU1Q==
Received: from D5441 (pub-142.188.multiplay.pl [178.219.142.188])
          (envelope-sender <adamszyma@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 24 Dec 2026 14:44:04 +0100
From: Adam Szyma <adamszyma@wp.pl>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: konrad.dybcio@oss.qualcomm.com,
	val@packett.cool,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] dt-bindings: arm: qcom: Add Dell Inspiron 14 Plus 5441
Date: Thu, 24 Dec 2026 14:43:53 +0100
Message-ID: <20261224134354.37472-2-adamszyma@wp.pl>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224134354.37472-1-adamszyma@wp.pl>
References: <20261224134354.37472-1-adamszyma@wp.pl>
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
X-WP-MailID: 34cb9a3ad51baabf8af4439b5d170a5f
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000D [4WPE]                               

Document the Dell Inspiron 14 Plus 5441, a laptop based on the
X1P64100 SoC.

Assisted-by: Claude:claude-sonnet-5-6
Signed-off-by: Adam Szyma <adamszyma@wp.pl>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000..6841bb2fa 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1299,6 +1299,12 @@ properties:
           - const: qcom,x1e78100
           - const: qcom,x1e80100
 
+      - items:
+          - enum:
+              - dell,inspiron-14-plus-5441
+          - const: qcom,x1p64100
+          - const: qcom,x1e80100
+
       - items:
           - const: microsoft,denali-lcd
           - const: microsoft,denali
-- 
2.53.0

