Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942265;
	b=MgCwST2LeGnlJAleNKiIi0jIG+UwT4UDCu56bO8k5hq+J2XA5VBimJFvO8Ji0tLcszw2
	 r0Kgl7Yp60f6nHOVi/YAxQdPyGrL/jZc5aYCgtQnUhPjTn6Mz9fD+1IiPvtSHt0PY9Qtf
	 Y/+9h9YuE1ylwYj6CytRJuKbCH9w65e9xTvajRR4ezG0eH7iEcpFi17DEHdukDDSM0dZh
	 hrzRjf7PvTZznVCTo9F/UnALmKBsIN6nt0zzKCNfBSwu08ahg3yaiSqyId6mLrEfABkQQ
	 Sgu9R6urQRqzWsSFbdObTcKFIZUmH16ofKu6DbjQLKbEWf+aUi/e/fl2JW6GhucYYkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=oqNXdhXWXabqSxP173lJm6I6XtMKXIASlI5+PNRngcY=;
	b=sYkeEXjuTphTsiMaAOxMwJ5RW3z5iaNLGj3ADBH5THH1eEYfe9OiqCZmFI+CzRZ+kHJC
	 9OhQRXZbZdQM73FsekQdw8SYnC8TOpzfG6oAgzbn4SE64YXMzgdef4iuE3HTauoI54Vnq
	 SonCEfq1XpaNkmXVZaGj9gjP68A5h9rmpS+BnqGxLVxPmK/Y8OHNA271x+oA2UUcJVvuJ
	 tHWERKAFUU1Jts4g/4qtGiz1uPrNEc0gnIauXwLP58rCBpMymAAIqwHR1DfPHUvZUBbJ4
	 xH+rbRTSRm0O993sV1MxV+CjEdaSHGNecCoVngV9gG3+vA1lMm2CYY452r/KN3cxo/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="dxTqC/2+";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2F6606A699
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 22:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D2F6606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=dxTqC/2+
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so3358315e9.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796942264; x=1797547064; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqNXdhXWXabqSxP173lJm6I6XtMKXIASlI5+PNRngcY=;
        b=dxTqC/2+7G4CYVCB9NZ5Wp9JPHFglCVlynWz6EFVHxHc4AiWsJdqqQPfVEEtxATq3t
         npRc6mEYIg1xQPHt7xcI98XVhuHcXm8ecTOMYtxJm/JyVcI3revwTkAnjtFoDGF5QEt/
         nrvzSKyjB/e5HgbKuOoyL0rM+odhk3v3md72JGbO5XpG6d0Ekn0Wfr6AfjkdONLL8zI7
         hzu+Ql+DPTBUtXLssQMFZNy6ofUzueYh1JyHgqRIivp01Wh/Myk4iHv81dJtaUZJaeSe
         EWMEgMzqKpyeggcTfH/jKFPshnMEV9VFkwljI/xZkvPgF2dtUouICHkZAk3EfcC3U45J
         bStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942264; x=1797547064;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqNXdhXWXabqSxP173lJm6I6XtMKXIASlI5+PNRngcY=;
        b=qbx7Par5pALN5YaO8ZWczLzZ6YCQXsWPwjjBXhJyN/Kg6T/4YZpYrndF3ikQvgegZA
         gN9GxASPCQRlW+gjC+flL2hpveDdtockbZ4qmwNuc7eaDbBkT53KtdocVynnbHrOoEMa
         5uvxm92P2jVevwtbCEUTxGCbgardfh5TrwKukD8x/O0x/G6BEN5dCf168eUN1CGqrIz0
         U6/+akBlZlTCtP+qRSckXv50Q9aqxyfBjOQHE7bFYxSfdO5H5Ldbqf1cEf+bPGRr1tnw
         b8uJsyQiRxrksPUHxXbhMxdkAPEwGgh/QRl0dRfmc9amr7GJ53gno8QZy7SDEypZhmmz
         tT+g==
X-Forwarded-Encrypted: i=1; AL+hErEGyLBlGJJftNWnXFd6GTZfT6XwL0wPhwiVW0Vmv8aAsRkICZhRSvSAQiABTnxs965pL6GpvPYy0KYd@vger.kernel.org
X-Gm-Message-State: APuU4Z+QATzR+bTeo/FRVwnF0bEpDvBnBEW9mPM6Gw70bQzZ+bdnxzp+
	h5LyTk2AILfyib0GrNE+SpHPVojVwrAIrza4np0f14go04fo4bZx94je02hhGsLOnw==
X-Gm-Gg: AZFdTZeJrwZULUpyAnkU5eIzTxTuUIt4F+RK7m/iBODwvITgeBfWCbZ2UUYg1TZJn3+
	QOdTnUeAgn+1xPCasZv9wyGxfobHLE5wzQzywIj7n/6ysbnFQ50L16EmA7HRga+i0fGN136zY9p
	yvzmpaK/UKjT1cXmntL2Qj8MsbMhzhq0S8LqGxtKGAVZA2haqt4MCaGWqARgLCksSAhUZ+pmOq6
	q3MmgVebOWupEJbCR3BkDrUQB0tOBnLw7URE/z6M/8zjkwHWzJhVBNGg17Tn4KyMIxduB/RwU/y
	i9Os/aICTEUr3qJRugQcZIZUTw7YkFFmmxttC3ZQ1xqwZW4glUGOEhd7QzOaix5lj9d9oMQFMl6
	/Dv4Q699DuaZtN2Y2/c3Q04VLKDLVcFDaZSjKB4qpE7MQTnDX/Z7qYZzNQ/fVrmCMUXfClToiIs
	NO0e/VtF+q1hDqD1OPBF3Ob8hNPtZj8iIFBRT+8kwhoXY9RKTxV4J88kOVO27/Pbmk8fELZubjE
	l78VvSqmh42AfqGwbT3Kf2NG/LaVNziNkEI8TpsMn9PBRJ+4O4+hMSLIf2R1TUGCtt4WrNIsR/T
	klJRBCY5q2eLDQapOTR/K4JKeIHUf4CCJaLRg3o=
X-Received: by 2002:a05:600c:3e0d:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bc27a06bb5mr13419845e9.7.1796942263857;
        Thu, 10 Dec 2026 14:37:43 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1178027f8f.33.2026.12.10.14.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:43 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 10 Dec 2026 23:36:21 +0100
Subject: [PATCH net-next v2 5/5] MAINTAINERS: Add HPE GXP UMAC entry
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
Message-Id: <20261210-umac-v2-5-a046cb62323c@9elements.com>
References: <20261210-umac-v2-0-a046cb62323c@9elements.com>
In-Reply-To: <20261210-umac-v2-0-a046cb62323c@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=860;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=9+h+9u/YBl5/scih2ILXfIFAbHKgUnwxZy2qVbvMt4E=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrGymqHgDj5dLRLxOT2oomC+iQB0eveFgWBlerl
 1940JWFOpWJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxspqgAKCRBimpLMgN6T
 y7RaEACcgi/++FxWw8+Brbm9Y2ZNBEs4qH1ZDn0IurF9SIR+JWByR/3B7N9/q3FwrVN4lfycneT
 1prBuFHqIeNHlhAUHpR1Vr9yaGV5qdJOBRUC8l7bTDpPpRxAB9ClIbPvWfOK2jsLEPpsz4apwSO
 Ob4LkWjqpZeOaVeUpFgR8nY0iYXchyVgPX3ctgjmXDWXFw3o6ncy6BWPZqQMLaHu+bLJoSd69Gm
 cvI5OAVQRr0gq5QO87U2U0F3b53ZmUnagv6Yhyt6aSYiB7uKVW6Kaoh7DHyqGEjOUmDITv39ZN0
 IkHzvveuHsqVqX+CSktmAqWyuTPZ7+TDwl6L6RS07Rk05bSPIJKJfW48JtYg6zFIp+kevR1Wu1r
 89U1d1X5LlB9PdfE7jsb5aLhX6JN1rXZ2fzTGmBCm4lBrgk2be9T4LWNXjyHxrbcabpKFn2TQGS
 EWtrq7glAPazQwsPCDBPgCoteu+ZBhjNOZWC6B9y7XMM/2bR6/m0cebuW0vcfonndEOskOwurOD
 5y7+DK9jWxsFxmXPxPWR1dvYyPpBiKSHfmooep5L4E+UZbGEqkbXExA7L4c47z12eTxx3sItaMn
 LNszaY6ixj6+fJc7ySLmgjI6WyKRnJZ59KgX9WumuqP3rW4Pqt71a8TkBWAZImNMUaHvLdMueZj
 bSUWepcTUJ33GGA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Create a section for HPE GXP UMAC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..d471c9193e8b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12279,6 +12279,15 @@ S:	Maintained
 F:	Documentation/hwmon/hp-wmi-sensors.rst
 F:	drivers/hwmon/hp-wmi-sensors.c
 
+HPE GXP UMAC DRIVER
+M:	Michal Gorlas <michal.gorlas@9elements.com>
+M:	Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
+F:	Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
+F:	drivers/net/ethernet/hpe/
+
 HPET:	High Precision Event Timers driver
 M:	Clemens Ladisch <clemens@ladisch.de>
 S:	Maintained

-- 
2.56.0

