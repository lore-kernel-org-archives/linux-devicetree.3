Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012846;
	b=wWOIxHqPU4I/qJGplsz6Nb2RIysukE5GDU0gYwiCVyH098TkSIjMRlVcuCTBy54AVXFf
	 aR5h6DAGe9eWLkb0FWlRxZxT3iT7UylrokjS/ynk55/zPl9KUmjUbcHUTmoex8DXi3up4
	 Ymbs8CvZnWMmHKbddGmBx0hTMGj5AnW0ca5nPhImAxeKboMdKqodJp+ZhMkYqZMKRTt5b
	 XoOLtLhTrzryJqZOpd315aR2t9VMHH7HgsErAxLyRvBJqryyw/tYQX7KQfTibwj+hSH0N
	 aJNHYVUfbGyiPu7q4cZuXZMO94GVmPYkCGhG3TnS53FZCKQikQdnZj+m8loKZZVWtpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
	b=s6ypm3tjw9xCDthuCV193rb5OSV+zirZbsyBQiXZKWoaGnXUiR+RXhEXYUa4J2DTw/0u
	 sVewuYhGiau4jpCo4wTf2GrmD1Bw67hKc10omJgNE2TTLABhTcFtGAg+215quvFtaw/wt
	 aX8JjG3AtBY7+9RE9SsITkEbbYiRLX57M4vcCtCeS8hz/dHdWIWy6QE0suiEbOiVJxtNe
	 UVQwb3pa8e8VmrYnRaJWS7ZngbY2n4qbRK/DwnYwypZFr66qRA5RjVYeOFr5B4yD62ZGr
	 DdIoxG54cyWSWMB+SWD+voJ9pZLxR1vz1TJp8vk0sVjWiBe5z547VAQif25X3j5O99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcdP2Ixe;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D049D606A6B7
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 18:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D049D606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcdP2Ixe
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8629c7cc36eso569989a34.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012845; x=1797617645; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=PcdP2Ixe2jS87hjhTfzwqtkZip0AP+Czo/noeaYUqEDwJSrAFSTDLtHfCt/8+/MKRO
         6Dk9cDf3Vn87xSrCA8MG+kPocTqReSN2tkFw73k8vyisZ94Pv+pKZVlK01AbQxiNtyRa
         3LKxxNKwmuWtBRKJWLIXkBwp1O6dwLFqw4GRvKq465gj6De8y2v3vDgpP/RVQkH/J45U
         DYIYVjR/sSofdMeOXVuT6UUxtzxvBPd3ud72HHJg7g1WdeesghIptrLGfZ0ppqZAdW6p
         6Imhj1mvJcFXMu3Dhqq911DV5nUpwCJtpRkmzm6xFh7xabty6byhUvOkJMwcEk6RC0Im
         2bMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012845; x=1797617645;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=D0oBm5swc2aIWQnDlrXnTEXvrV0jcZAcJBkPrx4q719Q9pR31jzrz6zk2vDTKDflIZ
         jF4j94thnzRFh+QmPcy2N8gSqyYw285aSDw0y3M4FbSvYPXbYRmhyIfnE2ANesCSzuKn
         0berB6quxgYPcWu5jtM1wq+FKkB4BmId4dSDFqjo6ErgovJ8PmaLgMnELDEMdzB6S/3I
         je020NLR+g9d2vLbDJo6BZiniuDahbn/cKc2XtHLbP5pEKx5qehYdg7c3rn4KXoOjwlf
         YBwkY1185hAreSiQdWAWNMeKbMFa7XHWvexRtV6ZxGAsyZi1l0PD5famcEF30dLahZAj
         GejA==
X-Forwarded-Encrypted: i=1; AL+hErFW90bWAWUX6EE43udqOUYUYrNQcy+LMthreZYSaZZ5tZ+8Tuv5VXkGSTCjBNrNwfxV+2bTmFpp7JWB@vger.kernel.org
X-Gm-Message-State: APuU4Z8gqwomGpQeNbmSAPBi9pLWeUExQXjBKzNXpZa/MiQoMvN1O/S6
	tyssLucVJKkT+3j6IDro3exKw24PmNJXJrRER81PPZbRJs2oyi727acN
X-Gm-Gg: AZFdTZc7C9hr0mkl5MqXHcZwkl/2pefQ6LzWBh/JA/jHnmN7ipOtADjtC0d2BQt/Z6i
	tn8LxEl4Bsxz2K3M2beKB21wm7onrtyB4b7XaRRjlf/2DT4xZ0s9cG1t4PQIw64M85bNZNB5HBA
	sqe7fwkAS3+bFuhUUsGcSRODWQRwwBGYn17+mC1J8vRTuOyi89OAgJU2OCwsOnx2PRyxt8ZxJWF
	XQ+4fWxKbk4IIR0zowkBdkBfiXJ/mjwtPZ7SRruQfiIRvxtMT6/7IsjkA4HXM36vnHCV8Fp47XO
	bvmYJOSIsMKY5Urp4FWZH/xXNdkckVuhRf1atyVjiQSWcu/tHaubneJmugU4Per/UhEjsUWZEUu
	80+YFFC2ZeeGFnePyRXbea6983DYcr0DOa4IAAC6RrWrnA/4YUGzLMjCxnfYiQj7SAHpzZ3g0eZ
	RyXvUy5qS/V5gB2rsoaQzX3HDIEYV+kLerd6JpBiBxeHjHSjJEuPmLCg2mTaG9i2ls4y/kCaW+2
	PCbHpStF6kUgyUkpDkk0CEF+zWA5ZeFPkMm0IloHRiosOfiaPdzduMblMY/T7GjlDdJvOeVuchx
	bAH5AX0ZAZ8n7A6oxi3A/QplP2pgRerRs2rbwsEqrvdYdLdyeR9Hm4ojWmhddxZy3TlcmQx1+xY
	kQ8zi/V46adR4DPbvh3SmDA7bSuD1aSh0yiDkjET+RVOsErgcl2UD6AHos10CziRoXw99tJ7pjQ
	qp7GkFo3mMlDymQPRZiAqQTjzAoezuN7H+K0Mr8mh54jc+FlrR+0+zNp9cL0YU/MC/cQKiVi1K4
	hw=
X-Received: by 2002:a05:6830:25d4:b0:85f:ee8:26c1 with SMTP id 46e09a7af769-8645bf78f13mr4364254a34.22.1797012844731;
        Fri, 11 Dec 2026 10:14:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:56 -0700
Subject: [PATCH v12 05/11] serial: 8250: expose RX trigger controls for
 custom callbacks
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-5-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index cb882a388e02..15fd4647bb6f 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0

