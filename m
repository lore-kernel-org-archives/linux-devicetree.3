Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600357;
	b=JeMdZMuKDMPALxRRL2rW7ZSYbSvv6kVWKdXE8vlL2YddBD+W9u/JcTIqbHEFaoTyVf9h
	 rIiTDUL5dD45lHQUgaa4pnQ9rb6icD6oYUSpWpJbBGjD3GIU7HbJrEaoCvoMH9HhBTVJV
	 oqAcefvNoponptdIY+3ZyiTQtdOLMgPlQJjs9J0EjYBqDi4H9G90zecHaM230UynpAFAv
	 qoS2kSext8aJ6eAxOk0YFMa/YpyiCts9ag5G+76cvDXUrZh4AkwnC+Yne9frn6gAjAlzj
	 bNOUV8qDdrGra325bGtui/9lTrMuGjwjfvZBd/Kljkavc/N7G3GuZ0BYPdQuFIzQoLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=cZCLqSxJpY8kmdaMxBFjskJFAWrX1fY4k++nYRcRAxQ=;
	b=UlOEf71qdLssWVETDpNV88CIvWBBLqU/UVL9qc7GR6Kn+TYmGBHQqfg0nBiu9f1Bbj4h
	 P6FAbce6smqcxbRjNxuwW9NYkEauzY2jrcU34iUH8Q17MUX3sF+Wa/mZZ6f3cZYvJCO3I
	 uQkyc24fzTuYnuoA24VzPaqruFW3Dcph4Ju/JfzL7wFQEkXl1Xny22dV7gTlWsUPifCED
	 A2/r1oBbA8vwlNy1L1tjp7/95yR2GVUuI/FoqGOAqzunmOt43pV/10WcPs3MLr6uW12pd
	 gHEjIRDc1vVDTNgX3N+PPnYZTHe1kjlsy8trANnPj10q3rJtIhgy3QXfBpfUFJ1XkdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKbsngpO;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772D0606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 23:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 772D0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKbsngpO
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so45922e87.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 15:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796600356; x=1797205156; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cZCLqSxJpY8kmdaMxBFjskJFAWrX1fY4k++nYRcRAxQ=;
        b=GKbsngpO0Po9Q0d8Dz+BhbXoTrBdk4K4xhWwbnYvZaRbgwzE1T8hsKcVIljOZE6qxQ
         MBd69RxUOmyQLXL+H0dqOJ0F7ls62Rv3gC09N+/C5cWu6qXcxO9xY3oVXYmPqIxzJ85y
         6WPRr8Xdusl9hBKDSKi3CVcM72mU1R6A7G35RPK2z/V5oqjh1m8PjZrpbZCxLVDo+g39
         rXcgjzQ4oKsFpH0zDtP4qDPEqL2W1vqDh26RDIXwuuJCCJFYCwnmO0qDmqcYbJyBeJgN
         33MRUzW8hz0CO0KALnOujWaZfeX2G9rH0/rGYxua2tPTht5HyyfUqlkqAzt8B3hewhO0
         Bgkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600356; x=1797205156;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZCLqSxJpY8kmdaMxBFjskJFAWrX1fY4k++nYRcRAxQ=;
        b=Y9c0M23bNxnGN21wvWKxHzNiPQ8bE4qp/KAtTVY+DDo4EtE94poD8a7E5V0CKCRkFk
         XgGOUm32WZapxDRN23n6GYpwaSXGU1gtEVmMZu0PeQbnKkTc6R1QAbmHOjs0v31iY+Xx
         ZwKYs/+LY0amlcF8LC++eznssInJhV2ZyRfNXWCY9zGSw4G+rjBcGCYChN7N16w8Nvsl
         jqXQL+AhZBPQN3OJJoqkn24ERy1nEc04bGYDgvww4IJE/+TU6RqPga+mPZmpRFkkSsvb
         ku/U5DogO1aGWox9UNpe4opTy5dmhhgHbeRfp7JiNjw2/yrrPMrsez99uLMcZ2GcTZOS
         hNZA==
X-Forwarded-Encrypted: i=1; AL+hErGweHCmbOOIG9Cpxlp9XO6SOEeAEHTW50BiNiba59nAu/z3+q5bEFRDP0bntU8Kz+7tuoF8U5qbt+HO@vger.kernel.org
X-Gm-Message-State: AB4q+uElBWfrLCyXrUwADpGpJxmEHSgms5HseZC8HnrkRfL/3//g1BKL
	S2ztFdPmqDMXjKBCRpB/VXnoxUGMbT6FcIZ/qJraOR0H/4v/8jezJ3Xe
X-Gm-Gg: AZFdTZfIWmMljmxtaBHNgZJaUVI22X2GjndBXA0jv6/ybJxJZ1rc3c9hkEQRpblQsLy
	64JvWg3ipszz9iuQeGpP77ez5JjbeKjk2IS1uTith+PK1LPuf62UOnWvkNfIIKLVdZ4ecYW6nK3
	ZBrlYYiEkt5TCYfGzCyge70+avzZfBTtI7TeEM+fc8SJ5Fspr3mrEb59u8xFP0DGhjMT3MW20iA
	uRlIgNPv2btWHtX49DMtQOqzPek4PkpGsBcaI5E8Hl8HTbFs2CmxBSiNRD2sQDxMK0LGeuXgHqb
	g9znE3Am1cYgBNDvrXIWkJ0u77OmEEmDadS5dyMa7ZXIZ/B5mx8onSKddfSRzNc8PCNLEu1lN4c
	ScoLbgiqgmOEsm571XuJmFCix2+xn4VMe5dSlUWGRdkEJwsTEBajXkduLqkrd2FXCDUVx1fKnqO
	00L/8Tz/l8jfsSXVza1nEuI2TYLlcu34SPXqesYPOT1mZveJYPyFQdG2KeXxxLBwfbCQMz6Ejbx
	lTTUog4YRSSU8XKpKGqydTGWcDYvJlOeGttkyJJHX+7py0Do/EYVz6jmRio9x0v5GSExwUBe5k+
	ntbO5NvPP9R1+8AjyAcaDVKb7+djDp8OWPtRsOhtVtWkp1bSNGImJHo=
X-Received: by 2002:ac2:5695:0:b0:5c1:5be1:2ecf with SMTP id 2adb3069b0e04-5c3861b8115mr2093895e87.51.1796600355467;
        Sun, 06 Dec 2026 15:39:15 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39f024dc2sm298237e87.51.2026.12.06.15.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:39:15 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject:
 Re: [PATCH net-next v6 2/3] net: mdio: Add Cortina CS7542 bus controller
In-Reply-To: <2049d255-3438-4862-90ba-af4fb93b50df@lunn.ch>
References: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
 <20261205-b4-cs7542-mdio-v6-2-228e312ff14b@gmail.com>
 <2049d255-3438-4862-90ba-af4fb93b50df@lunn.ch>
Date: Mon, 07 Dec 2026 02:39:00 +0300
Message-ID: <179660034021.5.4772645226449275795@gmail.com>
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
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks, Andrew. I have removed the Reported-by and Link trailers
from the new driver and binding in the v7 draft.

Fil

