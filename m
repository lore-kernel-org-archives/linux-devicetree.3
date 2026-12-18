Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613756;
	b=x3wWz3i2wk5ZuX8o0yNt3x2veCdNlOifN13iDfmxMTUGQDzy8kq27I8vv2T4gbO6g6rI
	 LDqXmkSedv9sWApyUueJxhO2Pf9gbfHuDsAGeMWOrBW/ACYE0Kxo4MWvlf+1IQZTaSTGJ
	 3JuP3AjGMTSqAw9i2bUMiOHVTkucRTn7WOWag6zuxZWdeqqHtXM9Bg56T1HIJuruzwGWd
	 WjJdOESE3/5QrUzAWx7SEwpH6MVylhnebK6JpRJPgbvFJeCBuRLZV6xMNXI8OnelnIFqz
	 JPGo4EonfoxSlLA2loYwDqZu40ijhnW4BLfIkkPQyLlw7D1+VJ1cH/k9JhC0tH9HYpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
	b=0K0VOT/P3eIf/S1CEzK8yCSMOxJyTKOgM1yMBNvATSBiwQVgy4cYC0Sm51QDMp769Lve
	 EXn13tDj1H9ql23NQZyKEem7FHSgscrW+g2Ds4CZmjX1SIgBErEW+ZpXRZlqBbjEi9nyA
	 d/A4Y/bFbddjX1r3eUd7nFJWLYGj2FnvUuZ7RpZcMvugjep/vAJAajT4eak9fIJyYIArH
	 1kF38ZbnDeBkbARi72AOkbSzN/2kICdTbc17zgx8khNvZha6gZnkSDuT5rgNxa1eK4nsR
	 5bMkNH8xte1quZ6ZSo6jYXvIgX50gMp4DUHmRKcNHtGvqXXeI6yu2T1ROLSLr23Y4wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E62oXrrC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322A9606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 322A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E62oXrrC
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f5298ef30cso19605455ad.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:09:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613755; cv=none;
        d=google.com; s=arc-20260327;
        b=iVMO7vyfxr8DvbNvSviMHu9XVEuJCBtygLW01FwfjN+WpE7xrqxKZcSXqYq5jd7pGZ
         q3u9j3kVGg0CoNDPbhDkFoi0L9mwMG4RzuN8q+u3Eo34r06QtpwB3vX+k6fb5S9lKIx9
         U9L9uhvmprJ/3hbcU5l/FS/VfGU3JTVEIRIZOne4aaQqJPwt7onKMIRRCjgmkLP0N9s+
         B5WAE/NKpJbbcUPaVDYHD2lssht2q4OuLn3flDcphmteOfFjKuiJGjrmcZM2fr61LLif
         sjKeGBjH5xRYnEKRievO7Gc83HrFy3oj1n+kjAqVd13JVIte+8UBBURSUzbpnBMNABjC
         Ipug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        fh=kH1W43Hdtjb02QOwS9E+DZwoHZW1PASk+vZYo6sV8e0=;
        b=gj/T7oMnZEFatJt1iFnTOr0C+ZufWPMxQ8CQFcG0AXOOszDisrT0vYgz0wMBwFgrJy
         Tyk8Ac/DM0DpunRtasanIHzdNeGjWCPYCKMKtHUfD7/nyfv87dcm/hBVhZO6aK5RZ5Pr
         7ksmC8Qd/D8eHFYtX9As15JyB27fCOCxRrGLe6NxhG0MaIKFTBdd4XZzJiMgWfZUj3li
         tV8r6GWcg2pxp4RYRuChTuBViX+JbOaL8uedEBHc+c1QyBZkSTO5RNdTZGeD31gs0ISd
         mwh7XysWvf9oOzho+zQAp10dm5hKEdJCryRoXF5EwE1OtYTsrztkL0wRv96aWCFPdEtB
         8sTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613755; x=1798218555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        b=E62oXrrC7bINQh6+Cx8feLxZe7MsNUR/Cgns793UGu/q97VKdsz9seWU1tq9IRp57/
         gNsPdR3QR/UdyWsvyWoC2rNTmjhIxW0HkulYNqdxqVyWWqE4q7Ia5gUz4u9LLRCKljIz
         XjzXrWrZYaTE/d/CoXRqAo4INdB1RKk2y5buod7fTBrlYCMqgyp0SRVTSBc8jHnQGABI
         B8cPh7CYa1IZ166eovF0vdsHDb299Wrk/ypH+AoxMMjUC3ewwhQd3c9IHcthwnILIta/
         NEACzVzYljNKMQMY8eoRvbBmfgp7szTOibK8S2ovnnSHEQprvZ0jyQx8Qqh4hC59mZ5C
         hKKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613755; x=1798218555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        b=pr47Ka2HSuc8kotZTOer9LJBAlbwOza3aXN4s8JdrgZnXpz7cKreD5cGfqvr6BW97c
         uVFLMXL81k8h9I8vQ0xvDjZe2j4LBZy2SkzDeT6VJSCHC9zx86yEIl+V6rwH3IbupbgV
         u++j5F2yJdk1hwRhKD9clJCQstmyrMQpA5NgH7fKrL13E0pKjt7mu7HZ9FGUiwqMC1cK
         Gvpw1EtpZXUwSYEwF0y8SMNRaurdlKm6im2m+NBNsRVDlez9oLK0mDhUp3QlCfCq+yda
         ZIZrzUh4TBhYZOtcmmrJRHJqHlqEAhA9os+E3Rxslim4AOM/TBj7FIBYQr4q9i3vyNuO
         Kscw==
X-Forwarded-Encrypted: i=1; AL+hErEA5+nVD06G/AUyse9qT6sJ/5yUVR5nyJiJHokObKZSIR3MrW9Meb/Ntw1VOTJgPt8NPcGu9nxq/wY3@vger.kernel.org
X-Gm-Message-State: AB4q+uEFEu9mQNoIlHvg2C+aqWyVz4hgVCyHD4T4gRzMlGIMchtlks1Q
	H5A6/CkwL+Zk0Wvi85mdXvoHLqzqD3qTGh9ggln/d+BPg2l1jek6VENTDr4/gbVvfhoYj+B8Mh3
	d9N48cvQPYKLSRzPTAjEcpaPRm6E4LFA=
X-Gm-Gg: AZFdTZduwNq/u5OW0y29WraO8yhh5zIvNr5OFvCdcaQ01Opc9WrTQqjHh+5I1uEe6CM
	mn9Ym0tuK8AgqI4UWF80+lUOL1WNV0kzOBkMvNRJgr/5jLMy8ZkHZ++jgFqM8/fxWkCKKIfkEm7
	I8FHksTn1G2OCU2CC7ss3JNxTtAlwxj/aOQiG415B9dyQiBbZOdSw9tktR/NsM8FAbvKlkIasGa
	jeQZmqBnvqzRGXBmECl1sZMRNANQHNfQ+wKAyBYzEXlRJveaBefMzcNBNuSrEk2Fe6S3fq/p/rC
	8qE1kOCHKLUb2585Sc1ls8hGwzAyZ68yfk2JMs0VmS6/oMQ4jPW45sCbWRH4atM0TlD8iz9UK5V
	EP+46yXe4izAtZNnzgDRN8IQWXQuC3zHvWDYiERacwrXaJKPEPDx7GYEysbm56e9l5JWV0qF/+0
	0U3T3iFdokzwEoAPDy1LrzfTlNuyC+4zFeULZ+q7Wg9xD5zC8+VJzEK4vQoDSvmO+oaPBYTaw=
X-Received: by 2002:a17:903:2a8e:b0:2f0:45a7:5d10 with SMTP id
 d9443c01a7336-2f548897a44mr54228685ad.8.1797613755399; Fri, 18 Dec 2026
 09:09:15 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218100350.1485761-1-stefano.r@variscite.com> <ayVVE-caCJdOhiLk@SMW015318>
In-Reply-To: <ayVVE-caCJdOhiLk@SMW015318>
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
Date: Fri, 18 Dec 2026 18:08:58 +0100
X-Gm-Features: Aa3M54oNpRpOsTz5wFpQxjir3dWqkHBzpm6AZDG-LBfhBmEY9q2JnEa6F9Y8ZdM
Message-ID: <CAK+owogFSL_JbW=-YuEfF+XWbALa8EV+XbUOfOyRL-595cQwZA@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] arm64: dts: imx95-var-dart-sonata: Fix TPM reset
 GPIO polarity
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	natasha.k@variscite.com, Stefano Radaelli <stefano.r@variscite.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:45=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:

>
> Is it critical for v7.5?
>
> Frank
>

Hi Frank,

Yes, please. This fixes a regression introduced in v7.4 by
commit 95ae1ad34565 ("tpm: tis_i2c: Deassert optional reset line
before probing").

Without this fix, the TPM is held in reset and fails to probe,
making it completely unusable on the DART-MX95 with the Sonata
carrier board.

Thanks,
Stefano
