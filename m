Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374385;
	b=K99OsoftLFrcKxu0xN2oERYPOJtlDjurjk+J6uzu49WXVTekMs8Jm71qj7X9mZxX5dWM
	 la/15z7u8T6b5USeXaX3ZWGm5ZHsoa7xzk7ju3ZtAf/XOtt69KNQKFiaOtKPRtTaOoax0
	 wSR1tAXbItHRUWI2hpYI5HlhYyX14R1VhwVuKGbG4+aQqxDU7L29bsf2erccQVr9oar3G
	 a/aBlimUuMClVpLUS7wiy/hTClS2dQKlOnR+A5Bwc2D+s6BfhBhrV8l9fM3Him8KU8Vm8
	 nyWgWc8Vlfjiy3Bu2taA9uwyQtr8vSB7eSEfRzLbcyXI+iDMHhqVzGuDRCB6qsvY9Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5CFRObnDVg4dtwUXkpct067P8ZujjvmbPPcH4lJ5vWM=;
	b=hVXoH2+zhjkXm4UlusTF334qQ6wiQdtJMbBUXEt0iTTw4iisDjs9Lm/HUqARsJIci5zE
	 qlLWc3uo9VbY5Fjh5HIAimJKu8vpeQkOSOgJNQjFxCkBvv4R+B0UOgnQW0FQAKp8uW1jq
	 4f/tmqJax0Rhj3OTSEEXFLf6l/ET/6HChb9iuu4bftv1pvrw3cb825lR3GnBF5n80OVhP
	 izhlhU4i7oz/OiRENB/dtQaQTCORe5jvyDzzjw1OUZPPDFsTqHFt+gIeH+AIM0i7VBKMs
	 5aGGYOWyaZRRdvZmeW7IegPWoLUmkiIHkXKpmEHxREhL0/YIBqK4srjB9oJf4TKojTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gtd+XS+m;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A529606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A529606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gtd+XS+m
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so914144f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374384; x=1797979184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5CFRObnDVg4dtwUXkpct067P8ZujjvmbPPcH4lJ5vWM=;
        b=Gtd+XS+mDBYIVxVjwf+DsbfMj+2pamcqanU+NvJ921G0pVfLZ8SW1QTLRjriRZlkXw
         k7eNbV/c9LDmemLACWpDgKmVTPaAJfHDUchskG4BlFBDjDEFifLJNe/OIpl7c7EXo3jg
         /yyBmcneLS8PxfGOxpzYEAeMnTQ8rhSTMMAjpoYDe1oxAjXFXRsAffFQvXOe9/FoJ7xS
         suFwZYkehGzmJQ1mldVfaycTnxI3DTWlCWEZ7TfO7sHl1KQuboeB8nQ2NWxZqaXLwa3E
         BoCojJQTZkN/SAX7JtnlAPJd6Dpo1ZjqZZ5md8nQ+wOyZrSuWIWTYJ/dnhihFefZ2yx5
         x5Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374384; x=1797979184;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CFRObnDVg4dtwUXkpct067P8ZujjvmbPPcH4lJ5vWM=;
        b=Wa8g61K+qlDq2MmDPW0It1FUw78G5bDu/fMxAaVLxj8WDdHkAPtIekzxjPQ/8eASu8
         r/hXgwL5LghfyDTGRyNK1M9iX7zsXCMiiRGmWvsdINZpR9vCRCmqqW17LD1InYbuJq+8
         8Bwsky6rUYDzihTus43j02O+cN5R6ANd3r+0L1UokUmqmOy9S2VvCTXOoSl6AuQAjKWx
         VaBfcEEN7+ZVSKdU1iAlvD7NMVV6xdqDXGn2exVYF9KpOItzQthvfaborFBjJaeq500K
         Uh/OTphx8QXDD2scQ3+c7ItTro8V48ZrpIZWFOJHWwLK565juwU53ZGJgtsnwbvIiqxd
         oORQ==
X-Gm-Message-State: AB4q+uHY5x2gOXTq1DpjCCOjRd6o6E1Xhp4S1SfaYB99RYkvPJL34i18
	i/cv+uPwIFMT4S8oatJClZZ4+cJXszAt5VZq6nwxoXQwn5MJELe0tr8o
X-Gm-Gg: AZFdTZcwj5+t3QaKBCE54xuXoHJp1n30QBEFVPj+jPwTH0voxD3A4OvdxW9Ukc3t6kM
	b+c/wRnH2eSdWhVwlRCErB7pLQnyg9BdqKMR5xHL6nmh72xQHpNnj2avuqp1MH048CkMIg6JX8o
	JEyFNAVBm9t7AxDcA/FKPNpV5grHzBpmGreRZ1UJ3hy9wyou83VWZzvd9Nn7V8Ul7yxC9QKEja3
	FDny1LUSdjY3AtiAuijcMAdnMI9Zx2WGMwU0fd3+mt8gdFaEMNgeT2Bh5Sb7D/S/y7yd+HQnKpq
	7x5M4wTlaiWf9gPxzh0LxvZt0yDksKe5EkJ/ioMP118321zahnTmeFn7DlNMNFSIN0T0UKw+vJ+
	/A+JhNlQG3Xua15Gj18Svwlen2YaGdezrdJevbRfXDHY6ZwrJ8Rtj+wdhL0ncz+l/m9cRJ741wX
	M/kCxdWk/IAPx+Rm/9BZDD8SzZr7GaGRBVCSQlrBfrI3Ypl95Ve2sNyyutJBxdBCgX/PJxXsbtF
	4tqMhvDRoxYpBc48RcPrsxq38ifWF6GNvRPz6L8naYkaejwaPunp05k/VJQKSRDGj4451B7HetH
	T3lCl6BEVC6yTTM4Y4L/C4d4x8d6fIO/zCQkY9crBWAjukw=
X-Received: by 2002:a05:6000:2311:b0:4e9:23ed:940a with SMTP id ffacd0b85a97d-4ea7ad5e1damr598052f8f.7.1797374383993;
        Tue, 15 Dec 2026 14:39:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm1273755f8f.32.2026.12.15.14.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 05/25] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Tue, 15 Dec 2026 23:39:43 +0100
Message-ID: <20261215223943.180580-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266733@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-6-wafgo01@gmail.com> <sashiko-outbox-266733@kernel.org>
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

Thanks, all three fixed in v2:

- power-domains is now the last entry in the required list.
- The gic1 stub has no compatible any more (no reg, no a9).
- The pmb node is dropped from the example.

Wadim
