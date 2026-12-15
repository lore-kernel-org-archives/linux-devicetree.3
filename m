Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374382;
	b=CPMgWjSpPL0nT7dHK68M1Pc6jlYeBIP88MzDZwNsrC3Wv0IdHKW5bTCirS7vQuqjwmIX
	 lMgxdEKOdWFkRDys29eW7lnPwb6W8tKL1yGGzcc5vb41ASzC3LHei7192dA+fcSa2rwJx
	 +Dw5WsZjvk/0A6ZCn+4TMiUM8MDmBYLQPbDZwLm9J8ALpIAERz25cfL79VNjkCwXpPCvi
	 3bFns32u50v0hcNK3XXkE+wYFRvB5aCooYO8uw8lAjiPv4zf2xIpjYW1G0Nulwy0dv8Pt
	 1bAYzSjGUr3n7lcKvu5GbFc1VXKob0qmYM7Hvny29kwWZjNenlTzolz9XRxmSHri2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2yBNXBJcEKy1r9j0xgJSLERrb9b5vtyxoGcGCvzeR9E=;
	b=WzTuYndgrE0hHtBDfFDcT8o/qdN1ECuta6NHmL9GwKNVm5VKLq22ZgD016/T03iquk4x
	 A/R5rBFJW3MCX/l9hFS9H5C1VRjTzbw8Viows6r6EUf9LzFBdi/NpGRrOnPPBN6eLUjen
	 tzq5hHBggo/J1IZmrL8TZ3p2K97Om7U3AxXGah4abaU5461LdDSY3HcSFivGsu9+JTKy3
	 nDRVKNZgKKwxvxtKZAfbMhRHep5mMArhH/JTOt72Q2OhaZ+tzRwL8iX33qdScSO/MedEY
	 Fj8t9JIod4kSUuCFg4VeZ41eXaxMydWzhEJzMIPrP+FtW8MYg0Cc00RkXADDK1Us45A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAnn5LNa;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69316606A33B
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69316606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAnn5LNa
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a32576da88so857654f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374381; x=1797979181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2yBNXBJcEKy1r9j0xgJSLERrb9b5vtyxoGcGCvzeR9E=;
        b=mAnn5LNa448xxQnqIwckO8J4tYF6qmvj9nnt86CYeGeE4/bsPugKtDJOhJ1QOP/bi+
         QVcumvModJgMAifdM4DBS2maHO9UxMfH71Qn8WQsyn2/sPJwMxmYpIUdw1exQi1urwHK
         kx/IkVAaDHpgQF1u7ZsDBtSllle8wc/35r/PByVSXYWoGMtHnlybSc36LwrvpfbZ44Mv
         FuVP0tdTw8k2ffoZptO4ISxTGHtfx/gfj68CCaC6mTS5UQN/SN/uHA89QKyUMI3NH9qa
         LPfy+zWFkS/KBYL9o0v6gRXTn2/Kj3NZogNiPuHAne2jvgIqDtD1tDzH22MCd6eO2NyN
         W2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374381; x=1797979181;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2yBNXBJcEKy1r9j0xgJSLERrb9b5vtyxoGcGCvzeR9E=;
        b=rgcK26WqJnadDmUdmYbUZqt8P5LCMw+ASq6XccWEKlKAiOsVN8sJU9sav2LVqsX3x2
         2A0NLc5dzt1fFif8p2iNSFCZx++AV6kJgVKCEWgZVlCHiQ30ZzeN8gVnLeZFqDPxhr54
         1HGmlo54NPKiEhRSBJlVwld1tfg7zTMeZxpZMlXZISXbVPVXdZKkMBh76CRHcYMWWGAO
         bh9c+yG4W++y8mRZ3KaR14yxte4hcTfm4D9P0ru/U82HgsOhFIqw5vpU/BdmZL+Fv16e
         WRGmOBjv3KvoyhUODoF2pF5zG89c+bURMmD5vFkmqpvheXFjpe6of/jjadWcW9AlPYXH
         gFlw==
X-Gm-Message-State: AB4q+uH+6L0RzxSa0eLzqu+gqtxHiDMxr1cUXwZJrAHuEluALBT2Vf9M
	EBYFZTUpTIdMbXNPAYvigElhUxoBIu8s7lkic1q3s+YwIq9E/iAOS72c
X-Gm-Gg: AZFdTZeVtmK231RX56j2TBTvmEqSEUkl1wgpKzMU++hp4ZFDSYx58PxMgNRe6YbmyTH
	1/5t2077+oScWGmkMjHl2WM5ZdJSbr/kM5JCCa6y2zKKojAw1qz3MYZIsYZZ1OSus06uiQZEdpY
	Lq13i25WA+QmAT8EUVua6qimtZo34jcckJHnz17U5mg2SNU7y2WBjLC1AMR6cADbOzZr804EBlL
	bdLZpPFd0JRU1erXum+kbY0z6diEZI7GcUmM/bvSVHzMrXGeS5AoPR3mjhulmaJSkZ/nvgumR9L
	5HMsCk3kw0uo1aBsDBZM2js2ZEhIdal5sl2ajBaqcnefjCKf3dvzAVxqumu1VvJeqHehPCQnXmV
	mkDxbLmH/E+HbCnfNWjRZnrk9GWWdY0J1mM+dHSFRBpF7PEnXwjxUKdoG2k2JWJ+WIa1B7pf/wL
	0J5eFkFMidRdGQqlNmkXQDMWpE/Hz0OoYf/3Ddg1LjGelaf/yGmZtFP0HDoW6+fy5NwX5FM9Pe7
	B++dwQKWOC7xoCpO3GD5NYXyL+E/I7eB3dH604f8QE9rMl14NeyjSWLmBrW6S8vQnsdBBluWCEf
	4L9p3e2ugd+iLzT9QuqYQ5wXQTU=
X-Received: by 2002:a05:6000:18a5:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4ea7c946ce8mr544986f8f.18.1797374380800;
        Tue, 15 Dec 2026 14:39:40 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm1291752f8f.11.2026.12.15.14.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:40 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 04/25] dt-bindings: bus: Convert brcm,bus-axi to DT schema
Date: Tue, 15 Dec 2026 23:39:39 +0100
Message-ID: <20261215223940.179326-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266727@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-5-wafgo01@gmail.com> <sashiko-outbox-266727@kernel.org>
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

Thanks, fixed in v2:

- The gic stub in the example has no compatible any more, so it needs
  no reg.

In v2 the binding goes together with the bcma patches as their own
series, without the driver.

Wadim
