Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550385;
	b=r6wfOavLQCKWpME0QyMPTU5JJ6HHcOU63VSyTJv6hh2vL512+JwQ0vO999yQSwZH65OG
	 2V05uzjEHsz4gia0ZOZK1MZ2fYL66A33v7EIMd1mjNJCu2X4kFB0YQqqdw3BY1ud0cm0P
	 UMI4al8Gz7bc4FSXkz6iiZj9rdF2OlORgLO/7mC4ZhLbjKNkpEJplHqH38EqE293oGPtv
	 A8hFOfXXqC34U0Q77r30lHOAFGz9XC4+qZhJ0fPFUxpahl4DQIyDPoD3qGj/Ev7Gwl9ZD
	 BzarWeB3rH6aHtNrvm54tE81qCAlqZHRtiKM0SKl18Yr8ZY2X4FRR2X1AdscI1jv6AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
	b=dwiY7Q0Ec1SaG23tWDSwunv8/ImtlWUj+bRwI1ggl40nGBHBtc04QjRfeg/+RDnynzpB
	 J8DHD8v68BZIKi9MQZyaly5iEq3MMMolRge3iczghyIkLevosZwuiPiUWjY3wW671fjUV
	 d9l5DXsty9zGtHR9WhEND/D+6H31MNpbZiqbsbu3Azi7gU1tD2G/D63/ymAXg5QGJKIN+
	 8AdEtt+SryPwcVCa3HHzQl1lp0kolaPf0I4YYTU4c6ab/7+x8fepc87verqtKt6CuCM8b
	 mAjkM+U4xLzUQ5dyfb19CWVvunzTLOoEbMa0kdUDUXBc0y2BVephIKW45PRpQe9UI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yZNyCZ2C;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E57B606A69A
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E57B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yZNyCZ2C
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5235be7be9so716024266b.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798550384; x=1799155184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
        b=yZNyCZ2CzFBnLFub2xq6tgP3mWSkzKzKMzxAWEC/4vPCVAvXIxNJu8keCpeHTAvKrD
         GhtqM7HbzzArVS4m/ZbI6/em/efStGETQ7aKJjofs/km0kdW6XzI5OcRgp55AAdnSfb2
         GM4x3fH9pVnag6tu3bNnXVR5U30QTaNxMyxY1vfrDVlyUW1jMg1hXb1mLnNBY8EJ7png
         vuqkhz1R9aZbHVQ646b+hR3p4lRCVaZEVwxGr++4fIbuPjRbKS7m5thKRhFpFo46/8v+
         tdbW/JCv+y6dbAfP7CoVoAl4y/4s7oSd8hkSVNtKbf6pJjSJUV6nesE7LlMVET0aboAW
         ne7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550384; x=1799155184;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
        b=hY4JDFQEko6tnJ/s5lMLlR2++4FTyXQa+zRTxnEHCa4RxYXu6B86CoQ0VtWajvU+xi
         0u2SAuHg4BIQZldErTbJkjaLzaGTaV9dQQ28UUlEU4M/JSJlrx6W8AhXqLVFIvnukSPF
         yDl6U+sWMcNkcE41xnCF3immFjpeX3WJnE8nmyLd4gJ3+Jh27JKqUzd/qelD2XfHvL0o
         sapsZi6KDd+NNorPffTUZNS0SypMiILEgYWR6qlVCd7HkyzI6B+Z2w5sk4xnecvRf3w6
         FdxLCT/J1Rav3LDC4+Uj89NLiYIw8rEQZW+in+CzkujkzGk8DsdZrUflSs8zMGeFtxnP
         3HkA==
X-Forwarded-Encrypted: i=1; AL+hErH/+HwNg1MGjgKnA01a35u12R/rm6aqDSm+M/PL2USKJ0JAFn/YrGOjM3YBq1gthScuranzGRzOaK+n@vger.kernel.org
X-Gm-Message-State: AB4q+uG4tIHVUrfLUBwuoxgtdyG0Z2Ab9q9Qf9ownquMHMbAU6KAVkHW
	fqypkyh29qIyqthkjrUbTfyVO/o36Gnv+jH4QYnG091kuG/vMBNski0EgR3Ox7clYQ==
X-Gm-Gg: AZFdTZeD1K8oYqTTGn+CBB2dgYdIUvZXt1fAOIDwhRIRx3BR1v1l0jZqJRGJmktxYbZ
	pxGnrZUca6YW+edhbCjWrj+E6su3tW4tBMYQn2VrZh5WFOwoXnsqn8xWhVKKGWS2D0GfaaQbeU9
	rJtzQ4An3KTF3uzhKZHS6bxUPd1jYZNiwqNENzr5juv88AwJQ/C/pwgx/h3oEv5dr1XMbzNuaDC
	e6tD/+F3DKi/wm6LREPkZGej8eIVSN2cao5XEZXrmgP4dVZp2bhxtowBqe7+CYhPsAGUizrTbtn
	t+dw0YDMBoXJwR5eGzl8p3qWjSeRkCTpKIS4vF2CSeyONlXQ2tC+EkFJDevR4PCcIcbClpTMqMg
	1j9xjaHyEmYXQRgIM5oo/fRhbUX7AdgXnAUcntT5UQMViumwSPuOX5JzsSBc7J7Rwc6EJRhdmfZ
	nGthFQAwjTBkh5LzS/pEHPmpYd4p8wT1hYqFInt5jMqnysAasSuQpJhpmQ0FI/0rojmLiGwHUsZ
	795KA970wr/8MdwPRTRIYic+A7t+8JMsol/LwhBQeLm4NT6ISSgHRxj64snUU+z0O/vZwbmzgxX
	ZfL03Ih+Nb/KQxxFVosF5hHBNNGkm4wtkkOIOPgjkDeMrwPDwD+pI0bvYLQvXauKN4w7eVEi+RA
	JBF7Z2z7jAYjtwKTIK4UspqPZ9cpo1wU7fCkUDa4cbUUnnGAHau79RUukEck6fJuS18+NwjuGdw
	XihLQNM2vXIJLrLFvXkObCxLXVMakwhEcHnqdP0K2y/CdP23qCDs0UffuHQENsdc7mEIE+pPju4
	RJKj81PjT9nm1dHUMgov0/0qHw1FSHsshYdnNZJdQcZqZAweU5KXj8w5N9jLEpmGsDyFuD59IEo
	f2ExSakwV47W2SihIM9Mj9ivVuB39whRmIeIAAuvTbIBOPBDSzpuptVIsF6+w/I=
X-Received: by 2002:a17:907:dab:b0:c51:982e:28be with SMTP id a640c23a62f3a-c59ea815e86mr1317592166b.26.1798550383671;
        Tue, 29 Dec 2026 05:19:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbe8asm864944466b.13.2026.12.29.05.19.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:19:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: krzk@kernel.org
Cc: andersson@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	mr.nuke.me@gmail.com,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Tue, 29 Dec 2026 14:19:41 +0100
Message-ID: <20261229131941.6787-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a7ac1329-eacf-444c-91a4-b14db503d731@kernel.org>
References: <20261228131600.pil-v4-1-julius@bairaktaris.de> <a7ac1329-eacf-444c-91a4-b14db503d731@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 09:55:17 +0100, Krzysztof Kozlowski wrote:
> It was reviewed, are these above reasons to drop review?

Yes. The version you reviewed asked for two register blocks and three
resets on QCS404 as well. v4 has one block and two resets there, makes
the resets required, rejects cx-supply on IPQ8074 and adds an example.
I did not want to keep your tag on a schema you had not seen.

Julius
