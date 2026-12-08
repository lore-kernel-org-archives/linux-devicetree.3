Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709230;
	b=ekdFypnQDWiRg6eDudFw066fHqUXKpx2PGrwZZhhH8zuub1WcviPAJ8oh+Z7NdqZCMu7
	 poLlG3N49N0g1hF4djr+CdtKg8c3TGlYmKkIj1H9vp7OEMhNhYpg4PyebBxssqNVgYH4T
	 159JmjCqKerO6m0RDc4AKom2+5+w0QKqp39z9UZI7FMf0bKi6uXJmnT8tc/MiJFncxZE3
	 yfeKOfKugo6vd7y5qZtf/gjaeeOqobCwLgpikasI/I22860uNFIoSIkTIGJ1S+qj3iT3X
	 RI0M3cZIcudmMdzzpOWkAgSIe4glT8ITBFBoTmdkNQ3PyGWjP6PYDEmwlBKqe4YyHHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
	b=l6gBFD0TpiEM/Ce8wHFzG5l6GUzrofBWD7sSVCftAs6sgJl4VGgJl7Iqr7CErrMg2hm7
	 IvjTMGEOW0Q0Q4Gwn3EE4xbjOenm+KPgGr9reZpC4moWtkXqAUvZraK4Ll6zNLxbi2hSO
	 tFFOcTDkYnJ9lqxuBJ0GP9flZJoXLMfGUaTUz75CnPoEkVHvr0Ewv1/pZf2V5Hm7ReLPN
	 3yQZStFLrT4VY6edGwqJBRMNcdHTNOmpKbNABdKAulF0rxRRln/dJufUEseUci5OVHFkB
	 mfxH6Hpt5FEbvdhN1w3pf60BwhB/Y3SjTVzSVMgTHhkyYBQnK3JHXlcY6Bi0Pc+nQ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIHdLsft;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE29606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 05:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE29606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIHdLsft
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so879869e87.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 21:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709228; x=1797314028; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
        b=YIHdLsft/Wlxw3Kv8yt4EQEjLOBxNPLobiD33QVDdKRrPiVOBvccH+y0cpdGqUUrUU
         Ji1+9Rp+v2Nx/cCo2zXaS/vtBprqVwRzg9oc0Zr00McND34Z9QwBIlt9kPVNn6oNE4wD
         JmpxZB1kAO27Xj8E55QIAnw+8ZVvUfIIkOU95SLuwUMG63KSgYjubqV+MxB2hkHFBhIq
         HiROl9/wNuWL+DXvc34Csk7Mui/itILWPu4D7oNNXnW/+ttEuYqp1KaMxpfuRxBHpXNM
         pNrYgFaGJYbbbdWD2zACYxSb2NdbXUj3S6aQmVr/OY6vDnqbfMk4EuG6fZqZeDG0Hyyw
         ivgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709228; x=1797314028;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
        b=ZX+8+L4nvR8mPDyyDvay9Gfm/z5Ldxofp/LzxP3KX2VpM6VtpexwUvazyJYjc5LGcQ
         L7xEhvsc0rvRn/yJyApUrLV2M2Nnc/PzWGm5hhxB140ZEdGIL5XVEGLC03dPYHpZMtN2
         WBMfykZJVa3vLNF8zJqsJm9d4Tpa6zYXHWxsXNQkVdRpzvNmlgaW35QquETpWz9E0PVl
         rYSV7ZxUSsjFaZLfyNRSpPKYoWvXckL89pdkeYshZ+0XhhqjXRx6QI+FDv4F8EV6j1UZ
         aMDQQzeGlh4OUoRPimjdJfioaRc6OgFydFrZxdlNmrrjDkXXXAQtYVM1w5kncJICgW48
         s4nQ==
X-Forwarded-Encrypted: i=1; AL+hErGJ9dbx83ElcbVD9+LUaBUKXKQK6uQuxoX/tJ/v0y2blLx5HRly3RV7unE6zQmRPAnJo3hsIuJeOUe3@vger.kernel.org
X-Gm-Message-State: AB4q+uFZcv7TkuXNpKvX4ebcG3rcIuJVvmRpoQ5ZRQj+omq7VIik6Eu4
	exfNr78sFmhTQWBrIW8JdD22ityUu7GsPCPTEq89FFVsf4hxbOu4y/7X
X-Gm-Gg: AZFdTZdblaq7NgxBAVqL4psSeRj7qKnYQCNURJmbB5zRYETDN9yVxg+0ByLvMtBro5Y
	whyAJuDKs8cemxDUZiWIaBNAqktPumwxhBk8xrvCk+nsSlUwXZNJ/lV/aSWtp6O2SlPbkgEdjom
	rjtFmoklviitOD5u4ykbldVLHZpTvI1mJEJyWUiRWqhmQi8jZrt1t4uKzSVlOsm+uJD1vL2Be8s
	kHkNzUbLDb9hRfsdOZk2sfuTBk2/gYR4HktASGh8JXCIm4BqUwaU5Qz6x6/sSMoF/C8uRowrr4o
	dho7BWMt/Fvo1rusgvOZg1UAIytsOfvrhmthQCnH57GNaEp+v+1wKf+6wsY1bXvIFuAgm1Ml8/9
	bePlJhO2WBxpaYRYEtOoS63kDGV9Jqlgp8L5yMc1YhLWdDNo4Uiy8B5xuFmWrCUKYMpm2TsD0Hb
	2a7XLZ/r/SrlpBR3w8JVKZFwOmLEJh3AqEaH2KBm8tTGLJn3ZLD3HrAe/k1niYyJ5jXNU3peIak
	D9gLVyBwSAtsSNUHXRZI1AHhrAD6rf23GScZxuaI9pTHqw1X+4+OU5mH1FOchjKh9e5gLdrR3RZ
	rxE8CtCWVVMa2nn10g4OXMZ2DHVH1wSA3GehZsj8oEtMJVwb2Hjdleg=
X-Received: by 2002:a05:6512:12cd:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c3861669a0mr3006487e87.14.1796709228442;
        Mon, 07 Dec 2026 21:53:48 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c391b01c3dsm2304881e87.36.2026.12.07.21.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:53:48 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
Date: Tue, 08 Dec 2026 08:53:35 +0300
In-Reply-To:
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
Message-ID:
 <179670921536.5.7727062866260949945.cs7542-clock-hardware@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Brian,

I tried the split provider on the Almond+ with Linux 7.4-rc5. The
Cortex-A9 global timer came up with the early APB clock, and the
clock-controller child bound later and registered all three PCIe gates
using the MMIO enable operations. Both Wi-Fi endpoints and the xHCI
controller enumerated. A direct read of the USB disk raised the xHCI
MSI counter from 195 to 202.

The shipping Almond+ U-Boot reads GLOBAL_STRAP[3:1] at 0xf000000c and
indexes seven CPU/APB/AXI rate triplets, as does the vendor kernel.
The board reports strap mode 5 (750/150/150 MHz). The global timer
counted 299,942,167 ticks over two RTC seconds, consistent with the
150 MHz APB rate. This did not measure the AXI rate independently.
The registers confirm that bits 10, 12 and 14 enable the three PCIe
clocks. The 24 MHz SerDes PHY reference is separate. I have not found
which inputs feed those gates or the PLL/divider topology behind the
strap-selected rates.

Would you prefer a first revision that exposes only the verified
strap-selected outputs, with the three CCF gates deferred until their
parents are known? The PCIe series currently consumes those gate IDs.
If a gate-only representation is acceptable in the interim, I can
keep that dependency in the combined series without assigning a
speculative parent.

Thanks,
Fil
