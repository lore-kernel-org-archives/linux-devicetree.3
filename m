Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952223;
	b=2irMdIUUx+dBvIlIdonm+KVvn5+enfJRnAlN/u3IyA4Pss05WO+XCcEo0ur6QWmtKndv
	 eyhF+AQ7sV8aRZ9Hd/+IUTUncCfJ1whk1c/wH+YDSJjDtyff649+RnbsurDsOW3noxt3r
	 J2JzHBstJ+5cIqyN3ySo9+MK8vCkyZy1DvQc8uhOQniwzwmg0oEqEJpnAqdbugwQIrvKt
	 4bRSFoU+DguVtrmPJ2Zn6zHUDWylXktRFEfdo9wAHT6oOpkZ3ZG84aInqRRNVwp4c59e4
	 lRlHxNgSLykXwyHUyqG3V3MGA6qjDogFWpYT7JWowRYJYYbWN/2kE+Xz2ZZot10vmBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
	b=GULmnyljtotB6qNcYtgzx6d0ytnNzeuxixEz2mQZ8h9sM2gznleyVvCtJGY2RlPTOG8e
	 63E9dkVS9WNI8mgE5PM76jVkO/RN2Wn+AI0URHRSz9QmjvOBCUHTA/welF1c5xJUAeg9c
	 XGERUkGrzQiQr4W5qM0y6VzBWIHd1DFKXW09wmfwklKmYkqcHqoDxnzSNoTwIAv4HOuBz
	 ss4RZIghls0hgSqb8ssRI7/7p4PfjZXKEH/2TkVY31qrzS5OXhBt4MY/mxD8hosbCIQA7
	 +FqRgdr5lP4AbCWwmpfmDemKl/MFHpSdc0w8Iz/sMtCBuPD8LlndS3EyW8259o6vqJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D7C606A6A2
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 11:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D7C606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso90860545e9.3
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952221; x=1796557021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=tBqXujLN5IgsnoMGvTEcZWystbD2AF3bL8wlBlyWukEqHlRhPZ7mkocsgSbkAzd7VD
         BUfojY//sFqWT0TfKXWKSFFC9+DHWVLW+LeYPuNWCE6hD7UscdB/0r0pD5kAkXWxI9A2
         1Y5EwS96ST9fIyai5TAhPyiVlkqG5k71dGTxHIrFe9HYirGPww+V4PUaBflf0oDngdaE
         OThajX+JYiVXbNEz8eIJnAS5h5bcl25i1WiXePnO6GdIu1a1diLQEVgHM7KokgXsE54o
         6KH9wYyUuh1ugxlEbko3fJCKr5cQlP4V8L27b3R/Uy06Y22lqhiVTYwKghilZQ7v3CGD
         bw0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952221; x=1796557021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=cbeoihBmJCuI+oRCn5u502uCom8Pr3Msa1H70qIFbwTsACrHOMEGjQ7Ha5XrjdtgqY
         fZx5aV9w/mABu+nIiL3vtRLAs9362LeDUxERNykL3SlACfvsqoD3re/9iT/dbs1x5w8t
         pfsvPB1SVDe02dYnvR4sm9ZbtWJxNN2IYg/vJv/DFCBJzfREE/UF3JvsRyfyfxSWj58L
         mbs7Linp4hHXzppSP3BvpIco4BVYxIcq7cuNeCSJ1LTdZdJPE5adCKydH2XDQ2qrtXeE
         WvZq0jD0ZzUU2GzSnsFPLcey2xq/Jg9sUYJW0T7AbDArBgsoM3DG1u0Cm4fV8IwV3brC
         S5/Q==
X-Forwarded-Encrypted: i=1; AL+hErGrdpyZ86F2Lq4SaBGUWIjkOas7mnqM0UVggIPF1qiBZf2y+/eMjsG7IZGPRi24W/MBBn/W8x0tyqIC@vger.kernel.org
X-Gm-Message-State: APuU4Z9ng08b8/e2cmYAQ0Pc6hzvYEjhrgrhz8WgGdEqOLlW5KBASB0A
	jHQa+/apIpCp+oG58I+LjisjmVHU7N3jRPPKUf8gAgGNLMar871pSn/Wjic7CelSWSo=
X-Gm-Gg: AZFdTZfSxT5GBAVLRhMKy+BPKaP9XKOBxYft7dQmNlJ4MPjG4PVgfDHw1Hcv8LiLU+y
	eU8HFnEHnf6Z89oqD593YUxCDXj+sIZxtKsJrmvPuutqinDa9TGumjthcZ/s3GVjDJCpmnVlkk+
	mMndE3REu2rLs2JlLfSVotHfP1DHVBgSBNoxYsD3d2GkpUdxFxg8WYOjOfMBgdODyhaJjDMxgQb
	VvX6Srv8SlmgtC8qAt77B6Vy4d6ko49ZXSohHnUy5vB5x+YU9Zyst2rTwH3jtV3wxsowyK3sM2G
	d8l++rI1YKF7Gr5vsgCrYymru15Sihq2xCygq2WRtF0clRng+vqYCcJb01EiFhjw93y8FHMS0Ae
	+uBItC4PsXhR9wWPIoxLGDMtGVrjHjk9PPRQX1cxLigMUM+ayrHoAdWze65Wu0YACX4ccz13fpK
	NqKhpuM0atoWASKYWEmh3cGBDvi2qZlgL2CLleyNc3M8SDsLyEFGRWMH5aKhOfN8NxzMSVaH15V
	/t9kTfP5n2BDAM/bSvaH3AvcoRJlIJDrRXHAJPwN5ux4l2+40LfEwnjOoYKWz2NjHBa/7MErtfO
	MQmeFsqru9wUZ/6uZ/xg9Yvi6N30VmcAEHvTpiXWF8EigSq+V15hB/FOaqRtZdwuae7JPtKaFF1
	QpSHrSckSksZaG8YfAg9U8Ib+/iiNxIXuCMnvCIMRV67mOvTSaw==
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id 5b1f17b1804b1-4bbafae24acmr202647815e9.33.1795952221531;
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:35 +0100
Subject: [PATCH v4 02/14] dt-bindings: remoteproc: k3-dsp: Allow a second
 sub-mailbox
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
Message-Id: <20261129-thames-v4-2-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

Allow specifying a second sub-mailbox that could be used by the firmware
in addition to the first one, which is taken by remoteproc.

This is required by firmware that doesn't use rpmsg for their
communication with the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- List the two sub-mailboxes as items with a description each,
  minItems 1 (Krzysztof Kozlowski).

v3:
- Initial version
---
 .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 278b88b7f906..61aa27a6bdb8 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -51,10 +51,14 @@ properties:
 
   mboxes:
     description: |
-      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
-      communication with the remote processor. This property should match
-      with the sub-mailbox node used in the firmware image.
-    maxItems: 1
+      OMAP Mailbox specifiers denoting the sub-mailboxes to be used for
+      communication with the remote processor. These should match the
+      sub-mailbox nodes used in the firmware image.
+    minItems: 1
+    items:
+      - description: sub-mailbox used by the remoteproc core
+      - description: sub-mailbox used by firmware that communicates with the
+          host by other means than RPMsg
 
   memory-region:
     minItems: 2

-- 
2.54.0

