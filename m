Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453178;
	b=LYKt06r/QFl2hijGpXrlW+roEN9t5uP6ejQyYoWkitSN7T94nqJ3ka/kfw9jE8tNxKWX
	 Yeyys8UPf+XgNaqu/DCbajtA4pFtUByNVqski4uLarPSQuS6fD4oO8OeOQlkB4ZNKLbdA
	 2A9x2YpfXYZ1eqGq/VhY8mlJ4TOaJ7cw6jjIvTHZvKuLNjCOrr6WL0mPCedeqXIW5ITU9
	 XfChjrvqNzvp4mrNUMK7nCZOZ/kM5NrTUngaAEH7dsGGXny+ucQmPAC8JtLcq6B1fUiP/
	 u8I7vGlQMl7jRWSrrVhfQGGitGx0Mt6gq66GmcoRxzvy5ib3nJMFOkgc2Um5AaP+xCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nPq4GwEjGdtTDexM+7tVo8JLVCi3zA3dXewikSvYwi0=;
	b=IY0byEORA6nKtsGygtZw1YuizntPRzxBSWbHlZchNcmJzBshquJP+myCRI95o2U3Y62O
	 zzURcntinLypu2JrSUpkHWSTcwBCCdkHN2IBCCTw5EsfUmjZAmel3taDQqOtAv21mGiJY
	 UGfz9xSOOF9ESpiug5B3BWiQg4J1jyWwQpqp/mh2Of5dVsTINcSapLobo4qJ2bQkZl+Sf
	 j2qSfqbKwv0Bb1gq2sQWFQR0OcTKwvTJtaUvwz/5QxdBuoyzXDxAOdzS+TJgxLISPM6fH
	 cPSb4AmaajdmNsC5BCtU4kat+qwvc0SZjxKYO74FEdMQYCquEdVyuRE5y+FaClbM3Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DUV/1Ayl";
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CFB60A262F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 20:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02CFB60A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUV/1Ayl
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2844505a12.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453176; x=1798057976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nPq4GwEjGdtTDexM+7tVo8JLVCi3zA3dXewikSvYwi0=;
        b=DUV/1AylrEFY5SfkzS6s+QD7ZyO9yA2g9w0cEUvkJERmNmvRWjZpC6jh50UtGNQejM
         WW7dOBsjPpQIXvF8FGNY86EbPFQz2AXtQWk8Ko8ETWlDUZAZRNHzc/uiwBP03qfdGuCX
         KQkKxBBn4/FJD2NToLO1PmNThyIrntqjn+2/Rixs99hlkF71LKCT1fZDtbhjoEiGoSev
         MvgyCVp7vdAAcMUiCKOQxNAYIzbCFr1MkfvURdcXGyYfaIICegCweHAd0vOtxsrHRFzL
         gux9+03GePGr1LbpZ7P4HCtpU0rAn8vi6J+3pvjT2PljebkaFUWIOKVBor0eUYnr6bsW
         iV0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453176; x=1798057976;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPq4GwEjGdtTDexM+7tVo8JLVCi3zA3dXewikSvYwi0=;
        b=DaKJN9+YnX6W9qzbeMY0uGj4c9dXdS2QYayyaKb7rnfpgAOkoFi6ZbTfXqHVpEnu1p
         v78lMkbtycpahiSZ2Kio87HeYTO/Jqr40H+SBi3I+uS46rfaONOeglrKJDvlFmYvTkso
         L+c90lIZ3+yNUOX4XSg5/cNQQZ/ATKVd/3aQutTqevzf0Af+XbnKc7S7LNkdAfmiQ9pF
         fB1JIrYgDLQcWsQFfmhNVTZnyd12iE61y0HTf51wF/essYframWfE07pLwYdVlzCJ+8v
         HxFhAO8jlVs4VueIHGDAE0h1ozXJ2LDhn1EEwEH96RTT2yiT8HTHfnUYSPFkBIc0YGlQ
         mt1A==
X-Forwarded-Encrypted: i=1; AL+hErFAXhmUVyBUBOPWBiGk1h6p8egUI7xCel6PuFucYQeFEwBZPYau/oA8vLO2wDr6Ys9QzudWO3svTx6j@vger.kernel.org
X-Gm-Message-State: AB4q+uGD9U8qw8kIWQis9dw8vdZaNLKnCBStoodr0XekX0m43mH9ln5/
	P2EpOKwhSXeVYntWpKF9sfknuD0tG3MNCkzrYIv1tgx6n3HRd19EJb17
X-Gm-Gg: AZFdTZeq7+GKvEeC64L7cvEUQtNazqG05BxFvg0k8RsqNWv+lDr9uyBhrSnI/nbg3Vn
	9Bo6jKC7ulwEPJOOfORj7JVYzmOOfFNVmH7ARIpi93TAgoNfDgBiLKkmCysyn1eKwcKkGqDVK6k
	z+qjqTET9q4BIJWDUzpD4K261VhZF2XbTc6dcE5p7x6XkUu2Z71gOwAvjie3RHXRnR2Tjdfeebj
	bzhBA/Od9Q9pOMRZJwrM1cBavSptkXONgryMprA1cd5adlsbaf1dY7rt3kp3do1JuDN50sc/w+p
	3oKDtDcRg31J0W2X4a3UYpw6SJYkExQHXXwL0G6cBD/S4hyhmnScs8NjAd5UKUNrT+YVTgp1bDs
	pn3RS2sVN/F5UZUkcXwVNEv81k0OpvvRDxoIQx3uAn+iKV9+TuVK0aVd/x+PspsVy254CrKfZef
	E8vm7bkik+GNDGUdvioVM5CcU6tBj6idffxaxfF/bd494j0grL5G9tYQsgo1eOQcFoC8i/njWuA
	1vImwG6fvbCIKUfMqM9eY/+LH/pXy3ADMzVyVpwxmHR1Fbx1BnrAqtJLm3E2+E/MQDCvUMPzHQt
	MKp0Xgux9TGQi/RSyc+FJsW0ACO+qRluOE6UQuP1E3G063+c
X-Received: by 2002:a05:6402:2423:b0:6b4:86e1:cc67 with SMTP id 4fb4d7f45d1cf-6c9619c5687mr2543720a12.27.1797453176148;
        Wed, 16 Dec 2026 12:32:56 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f4ddsm2107633a12.24.2026.12.16.12.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:32:55 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-pm@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Wed, 16 Dec 2026 21:32:54 +0100
Message-ID: <20261216203254.124181-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223856.177803-1-wafgo01@gmail.com>
References: <20261215223856.177803-1-wafgo01@gmail.com>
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

Hi Ulf,

please drop this series. Linus' bcmbca-pmb driver (in Lee's immutable
branch for v7.5) already has the PMC3 keyhole and the PMB power
domains. I did not know about it when I sent this. I will add the
BCM47622 WLAN domains to that driver instead and send it in the next
cycle.

Sorry for the noise.

Wadim
