Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234417;
	b=ya72PYClE49n2okPT+DCdzVgQlJfkZxYEFC6f5UXhVa5vD3yrKldKkO3m9NASKi0dCHz
	 ePOQHXEhMePJt1MiRcV1nQYqAIgaQricZl9gWVId9+XobiAbf4kJDaS9zGAr/I6vkY+q0
	 mz7RMVcFeI8lzF10jJV0KkC6zTJ6mpDE0T37N6A1Q6aXC25gC1ddhG805jAS0QA/g+C//
	 nyQI5Fw1kVgz321/+5R8t5TEo/vhEP7LHgKY1JiRH4ucHnvwyxEZfJA7ewxsqTk8Pwz6f
	 GOItY2ATqbxZWVl/78la0Y3WQlllDd3oHEPqgk3bZVHQLfL4LMRWWP5c03sJciHv3ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=;
	b=Z32Qdj/+HDRHkvkPignShiRn0L/zBAzh+SAY+4e9r3Sn51P+EtjhyF6AxYNd9DcNbRZO
	 IIjYtPNmHNxvMH02ZyuxM0AqziaWNON6tDxmdl2SowPuh3TO2r9xDY2l3UT/CpjCH8UTc
	 hVUNEAJS+11P7W3wFE3x/qYp9NQPdAMD8yat/rmToxA7N1aV4ca/S4su06xhOHxyIXnOq
	 /7ebek+T8exQBwg1PaDa4+YyxVGDD5lHMqoFuaacevuAFO7+dhUjY9VQR3uh4nFeBL/U5
	 s4IwauApDC0MPAtrZU4S01E8uNbR+FsXORP3FgnI27G3IXs6GJjrpH37L2hOP6vrngQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeBX52cD;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CE4606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62CE4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeBX52cD
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1747254f8f.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234416; x=1797839216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=;
        b=ZeBX52cD19WyoovBO1/TZdkGgtdSfhH+Hmp62JvMatQbxVap5RHsmD9a+uB7pvtBIi
         UB4ajFKxh4I1FY472R32Tkg46olqMxBYwFilT4JekydHBtZsaVsSJks190MrR28Nk3xO
         n6EIdQy/MPNAuD6dOAYxH1kLr4m+sKJmpilocKnxlZ19lnrd0gtjuyNENY4LyqNQc/1L
         yFtYD9NEGRwWhE/E5tka0kvXsirBCPZ/O+PFixfLCtLl7n41xQO2ysgwL8K7g87vruz9
         jjfgCpo+JM7tgJl2tvg+p96w2wxOteW4tNu4zAfcJeYNGLLMi6PVRcai7hnyO73Ciis+
         /IlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234416; x=1797839216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=;
        b=O7m0yvZ8STkjLsk16j6/VWNKBW65vxxO9cdIyK79oCnxw7hItabPOWLi6Z/s2Epk12
         q4I3JqutA+uH+ks7tRP2O2LzkQMrcmaiDXlIdZDgrzUImD/EyC4fcqNDBdt9p7K34A9U
         4UxWG7Prb6XhIgFbDmrfGjfQaoGjrht3B+IUi9pw8hwV2xrQoaZgV1tZEOajioQcTmPR
         0OafY+A0SuKR4ykmgbVj58L//RSLbrjOPPYD93zunqwuPSIIl0z2I5PyLJ+B8+F8XtSL
         PQaPAxRC7+hhKdQUBk9uDZoEW4T+bPpB/Qzz9hDYMRwshQMuiF9MM8C7tPqBN01DU8PV
         m3mg==
X-Forwarded-Encrypted: i=1; AL+hErHi5LiN3SLJu+0288E1tlhtWfT4YIc+0v1tHWlsCIGs1AdHLzu8FAqUXyxa5a5tp2lmKduv4tfXEvIM@vger.kernel.org
X-Gm-Message-State: AB4q+uGqA9Dc69nSdL4UIz4itE8Y5XmZdhMDwIXqUQpEj9up10ZLxPLr
	exww/UpZGoufg41Y+aZXYsNw6ODlEALzKZy+GVI2GzkU3cEXQc6IC7On
X-Gm-Gg: AZFdTZef4xsyC5u//Y54q7/OVxoiYRs6qrl6V+JbVwoahe01Vmfki0YoOvZpjJnqkfe
	9R6eGUcQk+opioUZTsxdsEjMqOsc4iAEBFaQxpnRSeGaUB9AjhEM7mwHVThyBidOCWdmdh0ZE5y
	z7Q6whdkpuLddfWjKXvqpXYFkY+s7n7Lr7oq4eo8G3e5kTaemW8M4a6wfh39a2NoCr/tOEAFlkv
	cVUA67GRCIhG47ywYzCyPRnHD7p3vrC8DeenYpCfu/pntjyChfGyHCDpIWmuBbK0dcdATh2TPen
	/eUJd4Ca5mEw7ffCNDOKe8aBbi8vQ9gJU0eFSIO5RAvlyv0H1w+rln392GpxVix4oPSaK3Ij122
	OB5tBWIF3eF/YaRRjC0wL+YJyUnxC06BBsr7ZpxM/AjjWrvi/QYxrkh6t8bLoE+vJtM51YzQwL1
	83RDaFCQ6Caa47jLpaE6CIKBUDQPTfYL6Hu7ElHJ0tOTazUmQsZyauMpz9IrSi62OBB+24nFfxZ
	j2U7JzOL28AT5X+XYttH7YFCTUVi2JO5niwwUJUHEP1WAkNVBjkvJ23pHpgYmk9voyjxAFVRSLu
	lubs7EeZLuqBTQpE+s0oiCRg26WRXr9rUokU+TLhue445gQSgeG2KCdWBrPDVAA7nXx8s7cG4hM
	kcaLE2AFPwock7mJDZ5/pNsfDIkfJfUzkYgLVMLXQiAk0d6J0zUicmecD95Ru2n/2iRGnfzSEEd
	taPm1QDM8fnb/5TUoo
X-Received: by 2002:a05:6000:2995:20b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4e4b56192c9mr9157256f8f.17.1797234415594;
        Sun, 13 Dec 2026 23:46:55 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm8417955f8f.27.2026.12.13.23.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:46:55 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Mon, 14 Dec 2026 07:46:54 +0000
Message-ID: <20261214074654.1277033-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <P2sItgLkRqGZa4OOeZAnJw@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <20261014072109.1759502-5-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com>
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

Hi Stefan,

I tested the LSP0 timer2 resets on the H3600 with the v7.4-rc1
console-only RAM image. Timer2 is not used, and its control and load
registers read 0 and 0xffffffff. I wrote 0x22 and 0x12345678 into them
as markers, so a reset would show.

Clearing bit 3 at LSP0 offset 0x0c reset the register side: control
went back to 0 and load to 0xffffffff. Then I started the timer and
cleared bit 4. Control, load and enable kept their values, but the
counter went to 0xffffffff and stayed there until bit 4 was set again.

For comparison, clearing the timer work-clock gate, bit 1, froze the
current count and resumed from that count when re-enabled. It did not
reset it to 0xffffffff. So bits 3 and 4 look like two resets, one for
the registers and one for the counter, and not like two more clock
gates. All changed words were restored after the experiment.

I am still looking at the other unnamed LSP bits and will not give them
names until I know what they do. Once I know which reset bits belong to
which device, the lsp0crpm and lsp1crpm bindings get #reset-cells and
the reset IDs.

Best regards,
Navid
