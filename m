Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987325;
	b=N7zzfg9ES1sXJyMh/F9HcMJ5LBjhl6Ay+wWiLISIfnZz5Giqf2BJFBH9lAwdupIfGLmM
	 P85tcpzpFM6cFR752wDsfu18j5xcjfkwFnYsaz5datWRxAyyIygHbRfMaFcHQyC1G9cpo
	 l1qoiFpkUbrwH1mqptWPjzSflS75/Qby++oBO0wcXzs6mcVun3su2BIwsNoBr580VJnF6
	 KSI9FrJjr5fjqViisw5gQpLVDB6LiE0gjG67XzUqn+GGbCSt/lmBcCtc8tx3KtiGnaMUC
	 Nn1cduFKFRBK/hQeTZjlRMfvCNuoWT+4RViLNQ+XjahAMcO7RDHUY38uV82LWhf2LbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
	b=3jLQOe7icH3RYrvlsoIIO3COqwIsu4GJ39pyn3+kYJD1JglfeqZ2vb7urTifuqBcHxCR
	 jR/tGHuL+MrNIwM9Hibb5Xb1R08vdUY5RH68p5KcEM8nNkfzzrf2yI7cc71Y/NLEbqZdj
	 Gs+i83w6mfqCJQ77TrY4tiAMf9dNxSoZX9CrdwT6L+GCXbnjWiMSaZGNmg1Jf1mUe2edP
	 ca4BxFYG5nfw4y9YTqk59rPagVZ/GjbYc5fY35XE/CiqNhIFQJ83oLsFkM5Gbj4qjC7Ut
	 IhCH/P5ppnsvBXJ2bdQHkVpBLML1mYztS3BUyaSv4PIl+1Ha/nYMSbNYpXpA4mPfNOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GslizhP;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF05C606A325
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 21:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF05C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GslizhP
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso93776945e9.3
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 13:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987323; x=1796592123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=0GslizhPBWrqxjK4YtSIlZPsiBsxrwQXnJlyzIHcJZo+xBfrojUBC9uRtiolXi0Eml
         p+LkZM2FiHxhWtQRpSjvoLijwPplEMLJSHWJ0OQFP6uCO8UaKtbzvBZFnw1A9A21KVhT
         bLtFl6SzI11G4g8bu3fzTv7Lcie8sdUaIjo+gcUIjLU0q0dnSdEglOlGBRhbfeIWvEDh
         HzXGxODElTc5yrRHFAawZ91CrdRIlcdCTbCd/9R3qwouWAUZtbjZjhlYkJneaafDjmQe
         JXJhg0UXD3h8qU+kvQmu2RGuHVh50yLLhjUR9P4MSUxTfv+cfEs9ha8a7sgaxNxJuxeK
         kOYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987323; x=1796592123;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=cuFgzhTxKZmALCnuapH5RM0wAV4zLvVc2/aci9kihntAt09SSfanZoPzbvqYO9z8TP
         i7LwBOBQe3glHzztDNmnuRWHTmvysX3yG4o8Kxc1mYozbbcCTsYnumCbXBVG5takd8gO
         9yXuELUngGdUc4GgSKngKyvFLieaiEnbkUTA9M4ZAOaEn582GjkvD1mIuXkP5qMUx1gg
         kpl7eHrEw2A40LKXWFqBU8+iDGiFrx4Trbo6KufSxx940n96+MuSq/1pa9O4Xy8nv2IS
         JZz6C+SI9uP66JZYkgM/rD0KA2tmqxR5isdiW5cFHjnGwCvc+X0DZRMlpRXOsHKp1cic
         259Q==
X-Forwarded-Encrypted: i=1; AL+hErHrvD/Mer9TEQxk2MwJNDjldDK4H6GXyJHUleX0Xd33MRpuox1z18iLKQWaOwsNIG4MCHCVZHQxb+5S@vger.kernel.org
X-Gm-Message-State: APuU4Z+8eVZOLPye4UMBWIPiSjiQF2srhkebSbFVJ4AdZ0iUBAsm9OTx
	ilaFoHXOWJ5SvQICGToSZtRqCGYtXlv4xYFZBZHR+Swm4ZePa7UVCw3/
X-Gm-Gg: AZFdTZcStXA5GaGEnsj5UXA0wDAM6/qY8mZUK+bedsRnwHrtm5IPZ7KBKMaEMCrnmYK
	AasrLhYzWOEREVUIg6EKu6rNb43i3iP7KuIb5s2ci9mGMKRPhGiSvFA8yQazZsyS6xNxYNf1XG1
	jbCYtoCE28n+r3PCpdoiPyZbPHUp2WZz9G5i/0il6j80TDN8ja+mD3SdKL4VgaFhjIlLncCO9W7
	arXuDhZjOww+4uLEemVG/I17zEI+J/RKfjiGl8Ky6ZFEW0ie1HKKxaJMzNn+gTAqwvoFA1QC8j7
	QGl+Ud2vxVpR1YLyJrVKL1ntgZfRt2Z061ydvZFw6+19gxa2AmScEg3Gg6R8SoRWYw9xdsBf5Rq
	30NaXLHZLtd2VIJL+9mM7EGX5vr2trRJbGYH5l9gfjPDX8UMajkwU82qFgCKDL4gRtw2CLC36nm
	RQwLz9RR+trufUgU3LszccbPWcfHOXJ54ODNXhNgqdYm8MJziTBw+bLQhugES5NrgfGqcXdL+io
	bfv/Xk/53tNSNrjq4aUUM17cE9MPfNi9UjB4ORO7MTl8m0XIYg6+v7rexJzzqj/NPWwguBVKqha
	/aS5aqJBhhxtmy0bCsdCmqTuoy/qvmga8wiW09t3M6K0FZ4hg6+rNaIvIC1ru/Gqek76fPQzXzf
	fE9dRLcZSR2BoaZEM0FNtetvkQr8Sh8rAKEQYkADE5b+1tFqyOOTpCZP11w696kioH6ZbMlX619
	3/nxWG
X-Received: by 2002:a05:600c:8210:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bb887865b5mr625677655e9.0.1795987322924;
        Sun, 29 Nov 2026 13:22:02 -0800 (PST)
Received: from kali (adsl-94.46.190.7.tellas.gr. [46.190.7.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm580735205e9.2.2026.11.29.13.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:22:02 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: linuxppc-dev@lists.ozlabs.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk@kernel.org,
	conor+dt@kernel.org,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	maddy@linux.ibm.com,
	sashiko-bot@kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v11 1/2] dt-bindings: vendor-prefixes: Add WatchGuard Technologies, Inc.
Date: Sun, 29 Nov 2026 16:21:47 -0500
Message-ID: <20261129212153.2663628-1-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the vendor prefix for WatchGuard Technologies, Inc.

Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..898bb9396454 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1891,6 +1891,8 @@ patternProperties:
     description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
   "^wand,.*":
     description: Wandbord (Technexion)
+  "^watchguard,.*":
+    description: WatchGuard Technologies, Inc.
   "^waveshare,.*":
     description: Waveshare Electronics
   "^wd,.*":
-- 
2.53.0

