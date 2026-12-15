Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340958;
	b=0aM5fYeOoSFzGKsIXS8INw1T6RJl3cqZvisSCwMqdEmGz2Fo7tKlaKlr7xZ7/rokshUf
	 +XtwqYHrDit8Rf45Zc8UpqA13hirPNs9Wo8DPtxahX0EtytAoqRDkJTV2K0qLk4yIFCsn
	 N4UOpJegz4I1SHQqSwo/2GTRuNMklTEec/eoFcZC/ed8Mx2v6rZ8eX5yFytLEDHLBMqVq
	 3Q3Hf8VIVi/RpNO9pYFRVWXtu3JzOYvxIoDvchGJK8KPdzVWiqMpGFOq6a7dD8H3GswTf
	 be4h9imwBzDWgZVNPLbZW7gvGbXC/kbFbXocBYEJBu7Iu6SEjcrmmOTqUFZKSe2fQHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
	b=huzC5J+atOkqSW8ptvK4fCuwPP9cgTVGR4jS2I6cvU6BT7Sbp6UDFSKWI4SWOCB2zuNs
	 YPWnH4IU/CPPkIZLRNwsg6MxhTjgiDNwD+Q1qQPe7JlIaLkqyjPXjm1yZ3TiDphjByLrf
	 XTZprFex4F8QhbylWOnqRve5TunFg/D8LZfwYyT6KETRMLy+gGyIKfqMF39Dr4zdew9FU
	 HdIEtGdcF9NJhzUyZ6S5ioDNevslgzIO/29cobxr806asbWR+PRqNcAj5QqK8Dz2QgdhL
	 uvwXI1qQKVyuiIm+PX2N2rC0Aoux8a+dOdXJc7F6UENjeKOsgCbxWC+aBYASZD4DeDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hLBPdNrV;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794E6606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794E6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hLBPdNrV
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b58410c467so985353a91.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340957; x=1797945757; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
        b=hLBPdNrVbJi2QnPNISQ75P0VCC9TzucjVd0Zk/8WR2KY1WJBskD/LfHX4H+vMeQvcd
         g9Hesrl3XZyI5hDKVHGO6/9l4eXBV2CweJgohC9Be2nAJeb0dnESjojA3/jw+crHvQTS
         mEa3v8WUN8onIwskfZN/tzzwg+XYu/d7QLYXQUJ6lmE1Ny1RK69qtfQxWTgRaGSvIBkI
         vykK4GwtLIuZgf7rsfTRUUKGch2rz09t/DQPsNkxMkHGJorvQ9geDeQroFfny3lvGx+L
         g3pfygSThf7f+ZoAqmwkbbwsLaLEJduBdHnAJRkph0IVUo6u5nKoDtpviXQJX9j2wtN0
         8BCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340957; x=1797945757;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
        b=Z84JOHbz2Xd5++RBBjLEKhMFBqjDTeRjZUoT347kiXFcAf0Y/70LR5igEQ9VBJF1XK
         aqY3e8SdsQOYjepbuQSDbrc898UMzHWoYBD4bs11B/G/BsJKSaRqd9pkDu7LCFEDVVxW
         Sttw8/MohVVJLQF3nTLaRFp9njlfvyYmAsscY/DJSA2mPKYv6Xb0r3BK4h1oslVpWbJw
         5qzHh5UZI3jC5n7TZFmtSBrg1gtqBEoYoJrfsqj45miVOUuz9Lw/z75dSQKrGonRhCUa
         z6wHyjQohoTAzhPYORxqmILaWPMijIVPciew0MgBxJceE5dfwBytJO4Kn9msKbQAEVv3
         QUjg==
X-Forwarded-Encrypted: i=1; AL+hErH19KusjJtWCv3s1QHkWA1PBdpXXOyRL565PmqkF5avf9EhTDit5N/W4dKiV+Tt40qpZcLVHORgT+1v@vger.kernel.org
X-Gm-Message-State: AB4q+uECOdv7n2oGQC74BYkgOVIdxJKkDLrLggNtnhoO8j6Ve33NqfUZ
	p1fk6/gHyIr8oxWBW7vhry/+HaIFSpn2LAStHzEo6zIZvs2+s1TjFXH72+cjkpJ50CsBXjofH7j
	3he+jfKEzESX1BUaEjA8Qrg==
X-Received: from pjbhi4.prod.google.com ([2002:a17:90b:30c4:b0:3b4:119b:5833])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5185:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b8e9d2cc65mr9162904a91.9.1797340956727;
 Tue, 15 Dec 2026 05:22:36 -0800 (PST)
Date: Tue, 15 Dec 2026 13:22:31 +0000
In-Reply-To: <20261215132233.3017967-1-ericchancf@google.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215132233.3017967-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215132233.3017967-2-ericchancf@google.com>
Subject: [PATCH v2 1/3] dt-bindings: arm: coresight-tmc: Document ETS configuration
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

Document the Embedded Trace Streamer (ETS) configuration alongside ETB,
ETF, and ETR in the Arm CoreSight TMC binding description. Like the
other TMC configurations, ETS uses the existing arm,coresight-tmc
compatible and is discovered from DEVID at probe time.

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml b/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
index 9dc096698c65..90946d07d99a 100644
--- a/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
+++ b/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
@@ -21,8 +21,9 @@ description: |
   sink.
 
   Trace Memory Controller is used for Embedded Trace Buffer(ETB), Embedded Trace
-  FIFO(ETF) and Embedded Trace Router(ETR) configurations. The configuration
-  mode (ETB, ETF, ETR) is discovered at boot time when the device is probed.
+  FIFO(ETF), Embedded Trace Router(ETR) and Embedded Trace Streamer(ETS)
+  configurations. The configuration mode (ETB, ETF, ETR, ETS) is discovered at
+  boot time when the device is probed.
 
 # Need a custom select here or 'arm,primecell' will match on lots of nodes
 select:
-- 
2.56.1.987.g2ec0ab4260-goog

