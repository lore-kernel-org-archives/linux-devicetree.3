Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796909283;
	b=SrJ4vtqGo8IT9P/PesnyBd/mr7pnaWztGxeoFueb6jowvG1LmHOJh0lUrQo0SG3bmjXP
	 XPYLjUxp4A5qfuRVPcv15xvDeiUNe5+MJG6KBM8QuNZKBVD9w1ti8zCmbn20fv5BXuMsP
	 OExehmnsLpgRZlA88vj/mspraC8K46z4Ah9OPiUorcEi11eamQ05i1VwWBDD+3FnFF3TY
	 s7ld6XoxDB1ExTrf7yiqbgCY+U22ZBIjpcr3HgAVOkJudJykr3wCq+niGUcvJTS6uy+Zn
	 zVf9PNpmN7IYxf8hAn0P1GnTrP54ijgug19OBkEMwh6f5cgkitCSYzMMITuz4sPXn+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
	b=MuLC5+u1kJs4vI72lRAimIRNjCEYRQHvJa6pK9xeycOW39a4tyc1MCmFG+6auolRe8sn
	 j2G6QA09009xP18HHg9DfBpdQ/TqQdhU8+HYIZEWd1mgFrFDPEXLGI9DFhCEG4dc4lYzX
	 9DdwbfR9boOSxea4w8faK/T4QI3wcd0VFbo+pwTiNfcDfeJUV4wy3X+lLeymd94FMhuq4
	 4Raen5PLiW9VQaqK2aShC0PR5jRrJry6ViPx/0YyZksS6IfSnwGoDqgz4TtMv0kLXsj+0
	 LCKREUh5GTWJ9unJV79qk5Xt5s3Q0o/hdJuiKbaycRGTEOFe9zbFXuvzZqH7o0WQPHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYAdpMoG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1994606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1994606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYAdpMoG
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so17701421fa.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:28:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796909281; cv=none;
        d=google.com; s=arc-20260327;
        b=EA9e7f2PCNzXVf8S18KSqnud8ru4qiHFlSWXu9wtzzUmdBi1VyUn7fEfMamZrw0N11
         kEVudKXlC96cAfV96kQ61Xq8lE1zRBiJcU5qJhkSIIQCqZjnx52+S6wdxwP+tx09HU3+
         V9e7wVHWBoCIsSy54QBo96dDrD9fU7nsfZx2h369818WR4JSkQAOIEkUSBFfgQl8QhAP
         9OmC0cux9SAQKy+hqc+Gwvpj2MohxRi5ShD+4S+8yCiwbeP2nITOVKTa/w3EAIiAfPpg
         5S3PDFvpO1zP585eDQDPr9fjP7snr5mjTe9v+Y/d0OQnDcT362BrJKbN/Xfrj4Ih6PMZ
         hHWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
        fh=kXEF+7bLzPHwIQVlSI7Sxwt2lbBsxl9P75F44oLn+2Y=;
        b=AGoNpFgsP7IqSwCz9q55hXDGAIdqvrpct2zEMGlLq+foiQiZHsHwYRMZtd7WB1BSve
         LiCGuwJbF+kAeL5JCuC9d9TMqdXPJCwa6wEssgiP/EdDGO6BBkb57XeOUz0+d1hEXzSy
         h4ke4DmysFMJgSiFISJ1YjH7cuqs6UIkJZ9opgLMDhDuaKN89R9NwZ0hn2Ue43FFAWZ3
         0s6EiCVomJuyZchzipgRkUAg/WgBXGFD7dsHjMhIg0zcJ820hLrhxLnWn5hchRigeSXn
         r2zxOgcJkgeLsjaYwCrMu7Owxk3BWpAB1A1xHwBAGKRBwAD4zqj8mYNsq7VKW9fC1+e4
         e2hA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909281; x=1797514081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
        b=JYAdpMoGkDE5vl37fKqWJJNrZD6W+UOZPqO9CS4iaPk+7ukIYqmmdTIdRnRSG0EtM7
         MjKZEbykE3WYQm74l8D6iFJBEifB1JJD5259atFM0FxosBA6tU6S8xT5TwWjnYdpRg2B
         jL2s2aNRbbW+pduu3yaMRSkEwQdEva/w4WkI4WjMlCXMUdeZ5/x3O++kFOa/Epo3wCdD
         R3nMFneT0N3g+Qt81kqFlkp9KgCSckIBhbKYsbYYXGU+FuX1CJs/X9xj7VObkRdGimzZ
         7nLDjbDnVHdwAdsFLpHZBZyE/k/9LDJawL1TSZ5F5bpGmW3p+K6S/9xu3Gumm8sQgXk3
         NXWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909281; x=1797514081;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
        b=SG/hOsOf/eIOQH86tJ9ZvSZ0V8nQr+kKaPVTOgywTNfPqreL8XOp07GAz2ADZAdHk3
         Zec7MZh96seC5O6T4dHqs9qlnK/gb+FLT4ri9do4piRe8lXKS2Ar7zTtdCS9ZlHl/Xcw
         QAaV5y7RG43vXH6K28HN7ogvDbZyR+F8+Uw7sxZqQAPXPRea81UByGKE5manS/HBpQqE
         O9R3bcumTyDylwUGi9UtmRDMzvPFHleGpwtQ4QiXKLjl7EtqpQnGCI7QOiberdK3B2aY
         b4wvw14OU47r6WOOCT26lPC6U1Mo/winakyYQSZNEtwyEa1nLhvKs/h/Pblwq5hKbDdD
         S+Ug==
X-Forwarded-Encrypted: i=1; AL+hErGm/3MCv8W4WJBcNPe1H0pyq24pWmWpF1eQs55AYXN7MFaom3Q7lhHbBr0j8EnPr6YU0OFQ0EoOMblw@vger.kernel.org
X-Gm-Message-State: AB4q+uEJzoSj+Z/bIoALM7fQI1Pp3lasYdDp5w+gDecbH4sBVlgMCxwm
	A1ogQqqrii7hk4ZEgQmlxMwnclVeU5pbphAd+/TT1zI10XPgxM08Xr+lK0ZdXSXbvD3l623vplZ
	tYCdn7h7+GkFOcmYKomUt5YTCCNrF+30=
X-Gm-Gg: AZFdTZeKyP+3wuoyh7sCevebuCe8upEmAxl9Da4xtVsJWC2Hy72IPfewai87lUkHFgH
	ITtgtkH5DJsIaeYgGpKR5oMOvVlLfG6SsjI+H7Ht6qYKbjL8lnDNIUiS0LLCzgdWkk/bBT6OIjI
	RDwt2zoOQdBQy+Hr0grXj7bvchwkxUkdvXKRdotWDcyQ272PRUosOT29iJNV2VTus30M3VmI53J
	OSdTOgrohb0SFxXdQnPn1ejIWwSSKGIPv4YHUJ4JTAnqR2r2v9RoSrv7+ySswbHskAei0EnzlU4
	IMFw1kVenGp4jD5WXCuESIdfPTr+aYcQff8kkeuRPh/qL9ARo8L9pTFW7po8RkqOgMH1o3ThTEk
	3lNSOdsl/reHEk+VjhrsCuoq5qmNN7+Lu44uN7l+tpcKp0bxyITSBOB6kNeD4Z8vnysc/EeIEC3
	AOyDU7NMzd2vaNSEavsqsbU78NIpidwbTiLk7A3alqRjJb4mI=
X-Received: by 2002:a05:651c:3259:b0:3b0:10d3:25f9 with SMTP id
 38308e7fff4ca-3b0447b4f56mr13876591fa.26.1796909280905; Thu, 10 Dec 2026
 05:28:00 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260311194531.70441-1-festevam@gmail.com> <177344689795.3706356.13043407533958417879.robh@kernel.org>
 <CAOMZO5BdxG2_raZ--ZrrTn=_i2HKTM=pCB0hWi4+CBRno3DGtw@mail.gmail.com> <avu_tZSgwxgnLvla@google.com>
In-Reply-To: <avu_tZSgwxgnLvla@google.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 10 Dec 2026 10:27:49 -0300
X-Gm-Features: Aa3M54qw_89o6iJiIyylvAb37q5vad4R-byfSkuKK6TsGntWXNdc2O2E7yF8ei0
Message-ID: <CAOMZO5Dy+hdO2t8J15j2mWKxjA_1tmNn5MtqQ1df9hFWw4TCnQ@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: net: wireless: marvell,sd8787: Relax length constraints
To: Brian Norris <briannorris@chromium.org>, "Rob Herring (Arm)" <robh@kernel.org>
Cc: conor+dt@kernel.org, linux-wireless@vger.kernel.org, 
	devicetree@vger.kernel.org, johannes@sipsolutions.net, krzk+dt@kernel.org, 
	kvalo@kernel.org, linux-kernel@vger.kernel.org, Frank.Li@nxp.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 11:45=E2=80=AFPM Brian Norris <briannorris@chromium=
.org> wrote:

> This must have hit my spam filter.
>
> And it looks like Johannes has this set to be filtered out ("not a local
> patch"):
>
> https://patchwork.kernel.org/project/linux-wireless/patch/20260311194531.=
70441-1-festevam@gmail.com/
>
> Anyway:
>
> Acked-by: Brian Norris <briannorris@chromium.org>

Rob, can you apply it? It has been 8 months.
