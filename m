Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843919;
	b=YFEsBFko3UZE5f0RaWU8JBwdmLObInQQmd2AtnYN5jmwMVa1myrXnvG0JXzASBHK8ZL9
	 Kc5uD+ynHlm16PrIMIDtNB3IzJ1tTvSFkFTT2bOdnlWCkPvulTX8xesFgxUH7UETsx1Me
	 5HpOAMtfsWiJkWyNOzuVh2yg6IR5QYOfbc4Ly/oa4RrVAUr0PP3MDGeIz49labWn3Ja2R
	 K0GTgp3GdxAEcVSIgRcUg5y4fQofaKgefcaO7pc5V9zxxYhVVqtGeaje71o7fEPyyfsJE
	 I61k1HKshALig7L1qp6lOMFilzTHN3j6J8eEWbXMZdRsRlz3nNnnB7jJISZUx9xVsfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=;
	b=oFU6iVVsaxAjMyrH27K7DSlOWPpdwYS3HF/PuFdqJfywrHXjTDp6aGLfDFVPYr7ztlD3
	 2BED77d1g5J8gZEuH5li0VZzpMbWUeizpcqBg8NLt7miiHQr7nRQ4Qm6cVSqG6KGSNckP
	 pcOKrs0dcK/28rwbGUmNCrqJm0RnLkUhMi4hWL62H+nZvn0kwTqNO6ANm4q8MAjuCuc2X
	 NBgjE+FGvVMSeXxsF1lvapqdmRtZEGxDvvIbfw1biaIiEzvaq8nNO1fT1ce8doyAVqnfY
	 vWdmyjpohIf99HmCyIJ71c3x7GcAWT0Jhu2qQYiikUXeJI8IIbNh4Z6nHEQzBAhWP8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yvci0Clh;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D17606A68F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D17606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yvci0Clh
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so1624109e87.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843918; x=1797448718; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=;
        b=Yvci0ClhTmRcao/CkQNtJdFcfDuh9lFBDH3V4cv8rsYg0gz6rTK6ToJGkBjafKYNaM
         6Ld7Qu2FDNUcDJSxETq8XxG0LXCv3512mrAw9++wePV3KaVuUYFGTweV4dIDs1a9ntH+
         nuxRghY22mKv16G2pLxuw2O2bxKRIHjNyE5zqpwyFi4zGxW2vxBahcJO4is2fyyC3x7i
         i9mXqmFbkU04H79ZJul1oDke4ITKbnQWmIRUWrynRozTV1M0a621Wx+mA3xgUlTfq0Ib
         EV5BxsxkY2j0KvBR3Mzi4E6Uqzv0QeSk6zUdEHRbJhrfMUeAbaKsN7tpTKiyt9HOu3Lz
         KkvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843918; x=1797448718;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=;
        b=XIQvVyFhHSJNE3M7lxljhGxveD4M3hhY1BZx/hw9uZYtD8JYhwAOxqm8RU51Ocouk1
         zTTAZ/9b5GgdfNhQq78cMyVOq75yAL/E1IORNM+7iffJYZakADUIgZbrw60cqRwIxw50
         5/trsl3X8tJyBsHGWJXQTHSs2IklAHlyvpSIV+CFxN4ibmS6sda961mZuWcVF5oEIHCI
         w9xKEBvppg2UzQWru3OoD6lBH2tL207HC+Mfmiyfa/lOM2Zu0uMoE2UVKZG5lSi8RRl5
         qO9bSbCZykTjFhNBqjo6UCllUviKleHlnPDEYQo0HWpu8k0h8WsFNeennsXGnGIE1w7y
         WHMg==
X-Forwarded-Encrypted: i=1; AL+hErHN0DI+/TzAZ7AkXLW61RS7qVmpMVpPVMsqWNdPm2Vg4CRPQ/KfdI9YxJ2R/vW2LpKLWdhXMMiar6Gz@vger.kernel.org
X-Gm-Message-State: AB4q+uGYR2zK+zZvYWZ5QFnFsF9wGKLc7UHV8iKQC1QvrOg33jIih2QU
	+5UWZa8OK+cotTqx19jXXDTOi8nhgqTLh8EywRJxs+47VLeFws3LDnvp
X-Gm-Gg: AZFdTZc3o6stVeAl8UYr/P9PUfwLOtaQZeLUltI/H7T7F/dUdZfV87WEVSsvaTXj46p
	0C1N4mlGZoPFw4+metP5pSDAmIUtxbsWRyg7cP/I2kzE4aFOAw66RK4cqW5T0roY/ASmWZr7HFO
	LHjhFyKmBKnrb+SNg9PhMW7Spqsrba+HG3v+UbCQcsuCHmfWuz58QzlANJnfyITjo7hXHxAxGf2
	NiDTbhofA0kfllSjEPmPQqBk1MZYs32O6vME3cPlfcg8LAnOzre8DMEO9/UH6Cbv1nsDzilA7u/
	OBtjq6EVfSGH5nVj2/fViJuh+ZJsVMMjXyrr2NXJkVKkRsAWV70JIpHtaZzAiIZx+Mds40+UHHh
	u97QCuMXJioUtj+Z4dZztIBnpUIiKFICm4Trs9xSKDh3tJuQo4akywqUEMLXsXxXyPjqXh6EkV5
	7v025/m/tPbUPVyT8+dXjb0rFm2SrBgQ880zpwwQCC+xEQgAIHtepHNWLpv0NKe9QO5y4fO8gZG
	2GnTridJT2clJEJo5vKLaHpxC7vK0mUnrnNyDrZylz7p41mNMtWjV0vhlT9rN/ua8cYNDf1U8k2
	WU3jZ7fhz6RVblVs0epCTRr0AOumxwYuitVjlSlT/j6L02H3rEY4rHhdUjKwXuP8nP9qV3Lk68X
	c
X-Received: by 2002:a05:6512:b07:b0:5c3:a674:3706 with SMTP id 2adb3069b0e04-5c3b4bc3664mr986200e87.43.1796843917571;
        Wed, 09 Dec 2026 11:18:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4595e4dsm716748e87.26.2026.12.09.11.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 03/10] dt-bindings: arm: cpus: Add Cortina Systems CS7542
 enable method
Message-ID: <20261209-cs75xx-platform-v10-3-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On the CS7542 the bootloader parks the secondary Cortex-A9 core in a WFI
loop that polls a global software register and jumps to the address
found there. Add the "cortina,cs7542-smp" enable method for it and,
as with the other release-address based methods, require cpu-release-addr
to point at that register.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd..7a394c500d6e 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -269,6 +269,7 @@ properties:
           - brcm,bcm63138
           - brcm,bcm-nsp-smp
           - brcm,brahma-b15
+          - cortina,cs7542-smp
           - marvell,armada-375-smp
           - marvell,armada-380-smp
           - marvell,armada-390-smp
@@ -484,6 +485,7 @@ allOf:
         enable-method:
           enum:
             - spin-table
+            - cortina,cs7542-smp
             - renesas,r9a06g032-smp
       required:
         - enable-method
