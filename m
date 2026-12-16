Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447125;
	b=xO1FasDQ8TkLXUCW6tu+lgzg3jAXquF0QDf6+Oy+UzaRjHK5b1byWHqAq5/dD3+tCAQz
	 OjNet0CY/bLkXbYHcV0H3NvvCuGerqnU6jmPC4Zh17kb7cPNrWGtgHfagbyq9G04P5puB
	 +/pUPSLTa1xqrkl+9A2lzVnHL5Tr3VXGTpbNkG7/tbC8FI0BGaAvHYN7JFB2k0cFRiuPS
	 mRFY1ZgQyjSUex0K8UcWiFlMVtbe+YAakC0Rw7YtCDCXPxzL6g3btLy39akV69F6GKfRi
	 8i/mYx/1YJ8Zb1mcrHZGtpnWrbDeuNTcb2r3/uHuFvvGGAsDCA6Z1W7ElehMldNTfzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
	b=YTcUfq9zM6IcFiZAwvTytA5Dmmc8Sq9I5Sa6Pmuk+4GQWpN9dr5DghqJ7s8Gf3+NDW9E
	 ZxTn/xT74ksILoO6SyLmAJNcGGbzqSbyBGhZthytuivhyb1BuctbV849wSnag3yy/JbXp
	 10fHN6uOCMnHXKYEIF6XCYwaLb9CjsIqNzP1k1e91SxzyAUE9KJIJ1CyUXD/I88ARbupF
	 3nG1bkvp6gjTxILNFd79vT4gfAHJNETi4tay24J7utWG9UgzlrGdPVJeVTbEK7uU4XO+U
	 m6QVo+dgMNSXYW3CKRrH35dYqC+IzlqnGDZg+Jubapt7om/8xbY/4bvnKArGQbl7sLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKZlCxBj;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC4B606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 18:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC4B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKZlCxBj
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso78515a91.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447124; x=1798051924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=PKZlCxBj7fik6SBBKvduO7WbUmmOnNFZHriw1BQOURC5SBq7D/RUAvz2xtw+ZuZi8X
         f48eOjSVew1rxUtF4J4I+e3Y4QxeF3HdexNV5Byo4S4hpnZ1YlRVNSlLr4sUIbDdei7F
         3iQQW+poO4zLIh+He4Cz30jJRUo4B/UzJn/KTb0RUaG5fgLVn3q68K4shkZtJo3Wl/ks
         rTQUNB0KEKhAdn3oS55hGdWWRvdRuVr0ZhWDMvSttCnNd7b8jJPNGMlDoidiRkRvl5fh
         T9MqNveDJ5mNQld/EUrh5bCy20YsJ22oMIqgawEC9/AyhqsN1/LA5dNyeZHUYOlqzeWQ
         3S2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447124; x=1798051924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=jQ5qE/tRQgKKl2UJ25aSlgPte2xVf3N53nVeg/reE7mxB/tEmTub5T7QjbSKW7TaSI
         hA1i8M4cZYG8yENceyMdb6YTcEkiVA9POgUWUJAP/uFdYPEq43Fx24HRfmN03ap6DavX
         ZR7oM42QgQCBTQUzSJ6MjvyEtf7XTILdnYTJi3/nisyqE6es6YhG35+UwehoRtXIBnm4
         MaRW5Y0g9Mjn1Y4vptQgt7a4bNkdevaLoe80kOysNDv069rW/KXVU535s23YK2TEfs/5
         Nuuyam+eaVuIcYITUukdRqXKcJ78KgRQTu9BUDiL5dxTqSqE/Yaj0WldQc1MNqTDarHY
         RUqA==
X-Forwarded-Encrypted: i=1; AL+hErFVwO6G8L4rlYzJVGXJOvdlN29Uza+i72tnmUx50ywetQewQllffDhJI4DnO2cpWkGgfGbA8qIUVkNm@vger.kernel.org
X-Gm-Message-State: AB4q+uFYyxt8fk5oOWwb/Ad2r67p12HjKSYrJuCG/GuYLaKDIDcKGVT7
	9Mc05ca5Oej1oUnJ4iT5YE1AHeTP0RQoNeYNo2X2HmD9e0Ac5SpV82O8
X-Gm-Gg: AZFdTZdbhYyfXCluNPWWv3M/sAWIFtc/iHKilNVR+BoTQAQBFsVGd1PKnp2Lrf6klds
	Dpx6Mqv4R2wwlNFkcajuIZLvW9lxSpMI/isFtimujqFZz9Ib0eDIOgQCZo+PDZEiklf7jlNGCTh
	PoDo3fB/tb5n9UuK+XDN3fXYiLo9CotSWs0iHnitOg/sPZwC4/HH+xKKHVPx/0W4W+cBPb3zQrR
	tD6e2+IpdpHXMIm1FeQ+3kVkH7isDiFZdBAyqk8Pee4IA8grohoAjn6iofWP0Wh2g6cfx0Kp2RE
	JhnlI2Jg1uWNaZpYaqTonOKyknutFLKOxVL9lraQ/JpMqNYGNN0ldEhByzhuYcK9wFocjSFb6jx
	24cR0DJ0J+OqvEkDdOUaih2yeQ+rbtI1yPMkHzz5dNlk15csHWV8BO4q9k3fj9NnHbsyQEQnV1K
	F/Dj/+EtgbzIl4FKWV1HSji5somtpQz0B+lJMPxEylc5xdk18qff4EpR7dOEvegIW9RviIbJb22
	P992LetVhlkxF63oYTEM1ijYqbUnVdTWS2OwOkEQspIcBcYWD0GkEwT7WB2ploJuHkMsVcjFXgL
	s71huTk8WWGAAXQKzxrTMdoPOEuZMBmhJDVA10ZhpZeR+jQtOw+LrIga0j5/LTOoH7S0xo0KOgR
	zXQmkpdHzIrVXbm3d2DGj6brP
X-Received: by 2002:a17:90b:4c43:b0:3b9:3017:2b59 with SMTP id 98e67ed59e1d1-3b94c9e5f54mr2935592a91.59.1797447123677;
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
Received: from localhost ([2.27.148.107])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm3651637a12.23.2026.12.16.10.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	gaohan@iscas.ac.cn,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>,
	Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 01/12] dt-bindings: soc: sophgo: Add the dual-socket SG2042 and the Pisces board
Date: Thu, 17 Dec 2026 02:51:55 +0800
Message-ID: <20261216185157.339088-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216-skimmer-blanching-56ef0d77319d@spud>
References: 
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

On Wed, 16 Dec 2026 18:16:55 +0000 Conor Dooley <conor@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:34PM +0800, Han Gao via B4 Relay wrote:
> > From: Han Gao <gaohan@iscas.ac.cn>
> > 
> > Add sophgo,sg2042-dual for systems with two SG2042 sockets. Pisces is
> > a dual-socket SG2042 board from Sophgo.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > index 99194d8721efd9753506137812eb51f2aaffc3dd..9c6bc4b1d2f366222fedeeec4fcc367fa1e017d8 100644
> > --- a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > +++ b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > @@ -50,6 +50,12 @@ properties:
> >                - sophgo,sg2042-evb-v1
> >                - sophgo,sg2042-evb-v2
> >            - const: sophgo,sg2042
> > +      - description: Boards with two SG2042 sockets
> > +        items:
> > +          - enum:
> > +              - sophgo,sg2042-pisces
> 
> > +          - const: sophgo,sg2042-dual
> 
> Does this actually serve a purpose? What will ever consume it?

opensbi needs to consume this node.
In dual sockets, the time is not synchronized, so opensbi must handle mtime.

> 
> > +          - const: sophgo,sg2042
> >        - items:
> >            - enum:
> >                - sophgo,srd3-10
> > 
> > -- 
> > 2.47.3
> > 
> > 
> 

Sent using hkml (https://github.com/sjp38/hackermail)
