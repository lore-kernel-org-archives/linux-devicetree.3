Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545532;
	b=sCV+gTSlfCDm9cUQ0Yga8fBU49JcZxAdwcPsXGo8ICnwiE8j5hQBZNF2lgblPKsYIvi8
	 sAOArEXDEa5e0WfuMENnK++FHWPNKKvFsfi+0HSHZnAxdU69RzdwF2hbAXiGPCrYsFUK8
	 j/VPWL0XFSX9A1oqToTnZRkMNrxoDsEQBMQfUARQ2gVlQmI4ErfpxV96dbZ8iBUk2eJH8
	 ajLz1XU79KTDEfpntD39vowrHUPSOmxst9oRnOv/qOFDC82oSiUBxUGxltBlGxKS3mHV1
	 O2edt/I5l5/pST+zGNMXMfi1B3+yrP60y3+ATF+jOCQ92ftYANykBZhXeeHtutspolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ONgejYE6Sz2kqlnnj5n1fplIOBdbR6QTmIoAH0ZF0p4=;
	b=0iO+ygVv004Kn9ppJUS+kuWLRS+ZwGOalC6TEF55uEtDV7tkLyV+XV2o/JoKuzpxW6Zv
	 oFKx7+dSeQIc4ari651NgCPOwFU+V/Cczm4BtJ0lRKXsyUBT3OhwstGQn5UFTcE6L7Qzr
	 9qoGLdJ9kKUZNWNXqw6UXKrZWIHL4DjEyGCH+70V6vbNSMKPipZGjOBogWeRhTLOCrr5Q
	 iuxOOcm0vCpS7sGPniB1Tw8Y4cRGoUl0f7bivbWkP9jvqiMCiR7Y0t+NYeZdO3qkyUFQT
	 7xYjvwXfBzg8x24CMr9RFbVRr3iWloynl5ceLSBYHTz6/prJGZNEM6OzK553FSL8s9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxFcLPDN;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2725F606A324
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 08:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2725F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxFcLPDN
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso3424838eec.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 00:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545531; x=1797150331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ONgejYE6Sz2kqlnnj5n1fplIOBdbR6QTmIoAH0ZF0p4=;
        b=ZxFcLPDN1Cf+zZYPxShKwuG0dyHGPsYGqBAAZHwZdmEqdVYWsdB/TcFKpOHApXFqIz
         LyonIjTk8NW9G6x+h0In+9M+WiwUooQoQjAnxGk7cyq01hyqpBlvgIYh3IDGd1d3oaiP
         lKRDpUUwDngeG1UVGUMIrAz96Yr7fkfNhoXgpi9nJBdnn0/CEtz7WzEa44UdqUnFVSPz
         FrJKrLiH2gBsgsWqRXH2j+s2aOLr6/tH3NTLzTWbr+Ly4EMeqGEMjDtK4IvCi9lkH0aO
         TGSbESUoG43SXHKNoQlLfXUGhX3Fr3rxr9R7f5VABbIP9SdYqGFaB3E+6lVTZjTj1LmE
         dzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545531; x=1797150331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ONgejYE6Sz2kqlnnj5n1fplIOBdbR6QTmIoAH0ZF0p4=;
        b=wCVRu0Ud+1tfyVgc4xFbmnKvepA9/+U2QvheZPkR3g7ouwYb7Uvg1mk1e9SOKOjKo4
         U3r5I/m2oYILiO540d1uiRL5wKqki3kJA/bTQQSaAGJ2+xTVX1lJOtUW6ySuU31CMhAq
         hpVEUVr2aOVBP7XEyyYq2gL45tNC4yCPPVYOn+25mVDT0D/qzYNXwLgRJtqgr1xvsmKW
         BK2qbiwGBeWPblm6QmTWJpOfTdmeCLNSpjKHhasuZt4H1UGTlvZQRbf2PCvMVdfV0yCm
         QShf96nL18mNveN9egXaxYFLPtrV7Avxz/4z9hdbfSpLio6X/1i6JE+bTTTOC2TfKArC
         YcaQ==
X-Forwarded-Encrypted: i=1; AL+hErFqlPzY7f7RsJvxVZ4WWx120hNXP2rwVTyx0aJ9kPOD/SJPpGG8vXTmj0HQTa+QYWtm6NG9mwEpFgUh@vger.kernel.org
X-Gm-Message-State: APuU4Z+37IYkwnK6Wbc3LD8V982KU80HDihzeD6RW2FX4y/d5hQcimVq
	h4IBxRrlDXpg0jyjatUtpcQ2XODtxYre5sfqMfe05m9+seBBvKDHQ/Sk
X-Gm-Gg: AZFdTZcfHrOWtBgfLExw5C3UUnGzJImZ3u52yJcnjFNYMAuwpBG/NMd/M7yZ6SVh6kq
	soPfuxEEid50UQHZ3Vzu2QCLIh+MkOpe/PLC4jcHzZSrJQF5AGLCPevNowhENWJyHBTm6xgIE41
	k9/wpy20r0RG1aiwrtbZcII+/sXezybSUqnVzt9MPkhyFEG1wr4ZAWY4NmfKEJ5lnc4fzJkkUs+
	CcPEeOA+STR8qrzlQE5gQ8IMwrbai0k9xBrGvXXm8yjv/v8aVwNKc58s5akcWGTWhD0TmQnfkcK
	nObzDER0c8VFi9eGz0s9kJJUSulZbS1hk5KVnKcKdwsc11ZztMt08kpz+pj/VaMEGhOzOfHzdgw
	db9b76Nh2GPUXj3GvSRsRID+vesx5XvHwhXJFZfR8Mgc9Yr/ahUt9d6K2M+b/n1mWvJ+9FKEntu
	XXMMrMpvoiK69iHUF0f8QNp5hgLhj2tpFZh7YtVaA9B7eRB+JS7kLYxlyxaRts9+iKPhs/JxAi+
	OTdYfRoTYvOHib569aJXrN2evNKnQHG+sdVyqiZvFFs1B/TB95S5ChU7kMyiKoQSp0K6tggCI5U
	AMt50yxfkR2g/GNKUaDbfhr2hQbAY053WTdwZUzozuhz27t4B4fx4htrsw==
X-Received: by 2002:a05:701a:c9d0:10b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b5d7114b22mr6319890c88.36.1796545531135;
        Sun, 06 Dec 2026 00:25:31 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.240.170.43])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm23353219c88.7.2026.12.06.00.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:25:30 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: sre@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pali@kernel.org,
	afd@ti.com
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prachoday Sutar <prachodaysutar7@gmail.com>
Subject: [PATCH v3 2/2] dt-bindings: power: supply: bq27xxx: Add BQ27Z558
Date: Sun,  6 Dec 2026 13:55:01 +0530
Message-Id: <20261206082501.10506-3-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261206082501.10506-1-prachodaysutar7@gmail.com>
References: <20261206082501.10506-1-prachodaysutar7@gmail.com>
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

The TI BQ27Z558 is a single-cell fuel gauge documented in the same
Technical Reference Manual as the BQ27Z561-R2 (SLUUC54). It uses the
same standard command set and register layout as the BQ27Z561.

Add a compatible for the BQ27Z558 with "ti,bq27z561" as the fallback.

Signed-off-by: Prachoday Sutar <prachodaysutar7@gmail.com>
---
 .../bindings/power/supply/bq27xxx.yaml        | 72 ++++++++++---------
 1 file changed, 38 insertions(+), 34 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml b/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
index be0f1f7292c..28b04732e08 100644
--- a/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
+++ b/Documentation/devicetree/bindings/power/supply/bq27xxx.yaml
@@ -18,40 +18,44 @@ description: |
 
 properties:
   compatible:
-    enum:
-      - ti,bq27200
-      - ti,bq27210
-      - ti,bq27500 # deprecated, use revision specific property below
-      - ti,bq27510 # deprecated, use revision specific property below
-      - ti,bq27520 # deprecated, use revision specific property below
-      - ti,bq27500-1
-      - ti,bq27510g1
-      - ti,bq27510g2
-      - ti,bq27510g3
-      - ti,bq27520g1
-      - ti,bq27520g2
-      - ti,bq27520g3
-      - ti,bq27520g4
-      - ti,bq27521
-      - ti,bq27530
-      - ti,bq27531
-      - ti,bq27541
-      - ti,bq27542
-      - ti,bq27546
-      - ti,bq27742
-      - ti,bq27545
-      - ti,bq27411
-      - ti,bq27421
-      - ti,bq27425
-      - ti,bq27426
-      - ti,bq27441
-      - ti,bq27621
-      - ti,bq27z561
-      - ti,bq27z746
-      - ti,bq28z610
-      - ti,bq28z620
-      - ti,bq34z100
-      - ti,bq78z100
+    oneOf:
+      - enum:
+          - ti,bq27200
+          - ti,bq27210
+          - ti,bq27500 # deprecated, use revision specific property below
+          - ti,bq27510 # deprecated, use revision specific property below
+          - ti,bq27520 # deprecated, use revision specific property below
+          - ti,bq27500-1
+          - ti,bq27510g1
+          - ti,bq27510g2
+          - ti,bq27510g3
+          - ti,bq27520g1
+          - ti,bq27520g2
+          - ti,bq27520g3
+          - ti,bq27520g4
+          - ti,bq27521
+          - ti,bq27530
+          - ti,bq27531
+          - ti,bq27541
+          - ti,bq27542
+          - ti,bq27546
+          - ti,bq27742
+          - ti,bq27545
+          - ti,bq27411
+          - ti,bq27421
+          - ti,bq27425
+          - ti,bq27426
+          - ti,bq27441
+          - ti,bq27621
+          - ti,bq27z561
+          - ti,bq27z746
+          - ti,bq28z610
+          - ti,bq28z620
+          - ti,bq34z100
+          - ti,bq78z100
+      - items:
+          - const: ti,bq27z558
+          - const: ti,bq27z561
 
   reg:
     maxItems: 1
-- 
2.25.1

