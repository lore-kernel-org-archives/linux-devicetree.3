Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147152;
	b=dkceSLcs5yuWSP9ngA3NXXYpt+ST3mOOxh0BbRm3wLyle7tbODzocEVq5gW0mjtu+jDV
	 ircN4cUjmi79WFaq6ARPqYQ/cLPck0JPu6A3Gcu9gkjlH6p4cNhpWPjLe+8eks6+B4O6x
	 p/5gofI0YsxHHm4R2+0bvASwLJc9dbZFBkjLHkJlMpOOa4EDlGSkQitrYvH4nzwFuGtxz
	 YQL4MJonB4b5fLbwczdgeLaSlJpt6Ntq71T+i/Kiz4B+XD0xaTqoxLIZScs6JUGq7xvcQ
	 fqmzS8h7KwKN1kieqOJTS8Oq/QGcC8tWKkbcl3RgHE1RS0Wlvw6PKLihYyb5jV5fMeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147152;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Vq+/yFn3S/i9VMwFV7Bs+WzLejB+OKw/BAOEwmK1Wjc=;
	b=jD1DUeMlSX0HvGaQY2yO/89Y2h4afqrEFYLL0nqzhDW/ckq3MIWiuajpYZ2noXq7j6o+
	 FXq9Al1yMDn+UavcFrQAjuocw1zamSKIxU6hbVSSpbdn7NsS5yYWOqcDktG4S+GB5n8Im
	 WjMGOclANbBFCd0lnSP4n4AbnoRSzaMp2COc1PG63e4GMcO2z/LRgDlys7VQ4wMYm1Cir
	 aV2vjmjgVofsSvdQLmeAApLi5t3EUE926pV11yUtgPETe23tyrT/pzFTzkcloixbpMKhC
	 L7a9VeTCzS6ZQhrcNcQw2fiysqd5baRwq2U5EYMVeZPaf3tIQZRpQedJDZ0XI8yUoGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CuiC8Usk;
	arc=none smtp.remote-ip=209.85.160.226
Received: from mail-qt1-f226.google.com (mail-qt1-f226.google.com [209.85.160.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E083B606A32A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E083B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CuiC8Usk
Received: by mail-qt1-f226.google.com with SMTP id d75a77b69052e-55d360ca878so103635511cf.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:45:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147151; x=1796751951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vq+/yFn3S/i9VMwFV7Bs+WzLejB+OKw/BAOEwmK1Wjc=;
        b=R5awUXaNMWw0AGkn2VKwVw8KIfozXRj2EVlO0K2nI3PlCBEpiVKZoDAB7AlJCEr0/N
         iuYi6+liayIAyEP2mXfXpnc1G0kxYtM8hqfMkk8wMydmHb1rmeOJUvNYcay2uZ5V8C8e
         NZnWJ0FNOlorEDrZJmkhZFJAw93xR0xRfCstt4qdk5eLeTKyDep5szq2/uVf30xkDVL7
         okQsX6wKcoaZIMLGBYoAK4sSuJzX+U/RRCxPQpI0DM6+wSSHjpPIiwp1lHkgyjpI+fR0
         fgDYL/mznkTQ/2zOx4xVNXJeJ0uzoWvFBtvmzVbyc7NmcWozSnBCl4BkDlQWx79e+RBT
         +vPA==
X-Forwarded-Encrypted: i=1; AL+hErHEEq0C4TWMoi69v5UQSOM9I0VIsRLbUmqNcLepCTxhjdEY6RT3DLzub9dJwLHRvqXYjeVJLxDeJM7/@vger.kernel.org
X-Gm-Message-State: APuU4Z+xQv6jZ73e3K8YQo2sB7h/rj1YEUVnOQPO5dpjKDHNszuhX6LT
	HGeg8SS9L14cInAtHryqqrMLZdGeaNkAzgOgfQim1u5WjrYL4w4u0lAV2nS1WPDmI9RU6n5fNIO
	Mw9mYVBpswBYDiVKatHrh0kOGaUqjX+ncScCR/pjfe8ZMTGZcAATDUYPLEtHSG3IVpsO02j+kdF
	YzF7hCYZVyLDCz67SchQrikCCsdaP6Uf+6oJa9TKMkRV8liLSbsCtwlhWhcDf6mvMnyuUl/9eXX
	u5v9+RxtTtHiR9J6Fs4TQ==
X-Gm-Gg: AZFdTZdOw5s6KB4V48KNN/NQhjfXkF38PEJgbvpw1LSTXSjdG/IXjH/wIXoZ31k7wqE
	I6XJMWyF/WgAdrXUPbA+BiAcqVz2QWcdspbE/E6EPc4dzdUTBHwaLBlwJwiB0mwrxcXw8pWNKJf
	bOC3H9FALPhi9yHRSZS2PapSiiipEyzUDJ3mpZmbYHLAE+LI9QpnOoEgKonRIr/ygSIU3eoHMAE
	oX1RvIgkKMANWyrs5yOgD6RHofUBKUjHYjchkjPBWsEPVVq38izybnPW378xVYqLrpqhVu56NyP
	fIO6FvkdwwNF8E7gGtJnfgCkpro8KPbOp9N9hoq6UUKPkjxgsczyQIX24jnVAUSt2NNrg+H36iD
	50Fkis60WGvRmEZncMCiZqJid5APE1aKR7Mv2MVI92L/TdfuN8h7JOqasJR7oaE0aFijJzqfI7d
	S+/KYoa34A7s82Dp6BVpjcc0pe0HXp6BLhtNVIPckhqzQ=
X-Received: by 2002:a05:620a:1a25:b0:946:1219:89ee with SMTP id af79cd13be357-949ba9c12camr6836475785a.45.1796147150639;
        Tue, 01 Dec 2026 09:45:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb3baaa8sm309248685a.15.2026.12.01.09.45.50
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:45:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67be4f2f42eso18591748d50.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796147150; x=1796751950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vq+/yFn3S/i9VMwFV7Bs+WzLejB+OKw/BAOEwmK1Wjc=;
        b=CuiC8Usk+IXJOWx5VJ50AegviLNnyuDUoAGDoxcPJ9StAlOfjr8lfr4wc04iJ1eO4l
         b0yz6cMT0VAw4qoloBuQgZ9wiW3UT+rYZkNswGKAgGHiQRwrB1GY33pX+3CuOTQy2lro
         KOc114d3xl8+ZVLZ4PV7/M+bCN6CaiTWuRlWs=
X-Forwarded-Encrypted: i=1; AL+hErHYjBxIcGyABWG9jFgGLXCJfS4r4qEysptwPdRYtYvqhDxC/fjxuiLCk5FzgiRDeVu5rtV7gHYw92Uu@vger.kernel.org
X-Received: by 2002:a05:690e:1907:b0:67d:a511:5e71 with SMTP id 956f58d0204a3-67df4528b50mr15213924d50.150.1796147149723;
        Tue, 01 Dec 2026 09:45:49 -0800 (PST)
X-Received: by 2002:a05:690e:1907:b0:67d:a511:5e71 with SMTP id 956f58d0204a3-67df4528b50mr15213907d50.150.1796147149166;
        Tue, 01 Dec 2026 09:45:49 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm327221356d6.39.2026.12.01.09.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:45:48 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-hwmon@vger.kernel.org
Cc: Yuval Raviv <yuval.raviv@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH v2 2/3] dt-bindings: hwmon: ina2xx: add ti,ina236 compatible
Date: Tue,  1 Dec 2026 09:45:31 -0800
Message-Id: <20261201174532.3114634-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
References: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Yuval Raviv <yuval.raviv@broadcom.com>

The INA236 is electrically identical to the already-supported INA232
(same calibration/shunt/bus-voltage/power-LSB characteristics, no
configurable shunt-gain). Add it to the compatible enum and to the
same ti,shunt-gain/ti,maximum-expected-current-microamp exclusion
lists as INA232.

Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
[florian: commit message, description]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v2:
- None.

 Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml b/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
index a79ade3142fa..410d2deddcae 100644
--- a/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
+++ b/Documentation/devicetree/bindings/hwmon/ti,ina2xx.yaml
@@ -31,6 +31,7 @@ properties:
       - ti,ina232
       - ti,ina233
       - ti,ina234
+      - ti,ina236
       - ti,ina237
       - ti,ina238
       - ti,ina260
@@ -117,6 +118,7 @@ allOf:
               - ti,ina231
               - ti,ina232
               - ti,ina234
+              - ti,ina236
               - ti,ina237
               - ti,ina238
               - ti,ina260
@@ -140,6 +142,7 @@ allOf:
               - ti,ina231
               - ti,ina232
               - ti,ina234
+              - ti,ina236
               - ti,ina260
               - ti,ina700
               - ti,ina780
-- 
2.34.1

