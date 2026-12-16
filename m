Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453179;
	b=LKto816emANvP10mvVdbEH+QEt7yfDlYi+F4GDbM62J8Sy+iRkdnky5NLE9uOD8KoRDj
	 2tMrhz1T30aRKWQ3809XzgAXpmQ1eyLDhUGRb6DOBQv/Sg8hYd2gBZqum3pF/T3WnAMpy
	 jut822rL/S20dHSetvopuZCw+AXKv9kXlrKwc4HO69TpEDBnYY92ZvUObILS0i0TcEXLn
	 8WZ+n7qjmJQ5Wc15I4/vhi4emNwurwDoTU04wXtY+AaVRYs+VL6hqYaWmm2yNC+dVADK9
	 kcy1u9yvXhOE2764UnTJp1GZZchESaUHZCzSEUDs1PZ0FkuIJChfqoSNV8Xttm/G+sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PlhQfQQmATHEYsEJBo9P55/47fvFel5mJEmfKNot8Wo=;
	b=ySLVodRWN+ewz7VxAXuxAYJGANASjm8XFMlEEYGP8xcKQmWBT2uIC4hcYXzIn6nzTyji
	 JLcokd0zkyNaFuJqfQU+UzUkyXyO6og5itK+SvcZoiBZjhLhuAbb4mfYrlISA557KO/RL
	 r3c4swh2j+lEJNYuykJ1TPP2KwdwC1kVNLHqKVWtiaj+fLTNQrTpuKNXRn/+vHjtZjI5X
	 4glHUSo1ve1vlPEqJ4m8DZHzr8zyodq4rbHSnHOK/mDTCoA8PAJjf0V4oyVJRR57OX+c2
	 g/2F0dFrT/i9oOjR8n3dteGZRZ3S8IsehPVLBVaiUDJQIGrij7HjKv3JBqqjqgHT3Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMghGxWM;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2221360A5BFD
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 20:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2221360A5BFD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMghGxWM
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5690bc00e9so10299666b.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453177; x=1798057977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlhQfQQmATHEYsEJBo9P55/47fvFel5mJEmfKNot8Wo=;
        b=LMghGxWMBR310oJlEgt4RMjpfG08RndtDYLJ3vfjU8Ssz6oyAAJ85QTFF4/55YpfjI
         Yp0lF8LDEO1+lDrBgN4XifPVRunHS7kQl2MgD/RxGQpSDtzybfXeV9zgPdo+eHy3+WMI
         3yDldFjM2hB8bIcj0QNIiPPTbtQteyhxPxE/CNyhBjsP77FWN+stnTPVIeoQ8J7Bd9Jz
         HwaGGw5Bf7g9eZ2+z4GdMKhCsMAk4tzjBuFiVqSleKzEiyfUILoCBAmEKiDBgno9Th0R
         lmJxK4ruqOOnAfR+zayElLPbtP6AAALl1AeqYKZtfYzoaXBLbvymaJ3zsu6RaVzmBIMo
         EMmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453177; x=1798057977;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlhQfQQmATHEYsEJBo9P55/47fvFel5mJEmfKNot8Wo=;
        b=XQoWNcttRxvq43mv9eQZURzW8X7tyvqeLz8Ef47t4ZG9XSP/O1V5M1X8d9ig2IZyDW
         vqBuS/cVGnTvBNNhgxKPQuQysFNmfZixa52S0jfgWvpm3WayBJY5e7WQjTSnUcQgIjJM
         28FzZ7lWor0JavYgDSjIVsYyKbmuMwHOexzWDSWTrqPx4zP73uqP8wPKZZef0hR+9BMM
         SMP6kQojN0gh6PtDvhlNC/PnwHr3gd2nbWiaFK+SABqvl79Upzcpzx7se7qxn27Jxi4m
         zZcR8te7/n99ybG0oSxTVokOLF9P14GDNkxJWUL9p7iLaZLzaYIL7tbLG7EcKX2Btsqb
         fikQ==
X-Gm-Message-State: AB4q+uE+1u/k00xejKkUInz3/whb2oTkGlqAoXvWsU8kHHvD1PCR9zvD
	CGPNxjqjrBHYCEqEY2jDI/UHZIoq/GKJVVAoQeZ+aaaaXh0MmgtvImLT
X-Gm-Gg: AZFdTZdZQXbfP8KtvuJEZ8Gnw88//ZtSTVcQPTdgU0hd2qB+2mQ5oc4Rs4Nl2w47uTC
	goB8y1jF1mzLJq5uMSeyDjA5janzd/IgCy1UQB4L2RvaQfsz7IUUUA0zqthCsOe452HRd5acje5
	LtG80YoAyWdl6CHumwb4yd8mS7ZZwJHQfEpyPUkYampZqRaKHlRzE437A4/MXDcBilvNZvU2VVn
	Hp4ZL8f3eZZJ9cdTc++SgImF21HCZtnPRKv2S6bW+DMSn/1lmViWppMoY2PxC4r0mHjeR4OulHV
	6QpYh5qDpp6V+LkyUi6W/klXynvWhSTYPb8d7/L4tsUtWCPUHbayPGGvA2Ya8bg0ol4Hr5UaM+c
	JHo/5Rm1ZM98ZZskSPxJen49PVyrUSZ9kJum4bNOF3mQzirIq/LcwibS46rSgovoa6KG9ufCu51
	/6JQxVT8j5k19rMehGXbN8p3ElR2zofARbJnJgxztYzk0uyQo0P/OW0ZQDUX4xtNw9yurjVAmiu
	I7CHuGClqn/O4N/Yzw56aUK2DUhiUFA9VCsC0O4s13b3Ja5gPFPXX3V6Y4VMUTwrapoH9Zw1Ywo
	My6QbAt3rmY4UFhsP/ijJvM13XfSHvUTOGbnwCoc6HjuYQcHdUtnMN4fBhTmaocfP94U
X-Received: by 2002:a17:907:1ca5:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c566e4f30b9mr329616766b.39.1797453177163;
        Wed, 16 Dec 2026 12:32:57 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93502sm113254166b.20.2026.12.16.12.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:32:56 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-bot@kernel.org
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Wed, 16 Dec 2026 21:32:56 +0100
Message-ID: <20261216203256.124252-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-271556@kernel.org>
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com> <sashiko-outbox-271556@kernel.org>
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

On Tue, Dec 15, 2026 at 10:58:17PM +0000, sashiko-bot@kernel.org wrote:
> Should &nandcs set nand-on-flash-bbt?

Yes, this is missing. The vendor kernel on this board reads the
on-flash BBT ("Bad block table found at page 130944"), mine scans the
OOB markers instead. Both find the same three bad blocks, but it
should use the on-flash BBT like the other BCMBCA boards.

v5 is reviewed, so I will send this as a follow-up patch on top of
it, after I tested it on the board.

Wadim
