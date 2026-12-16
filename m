Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797404502;
	b=QBdE99rIzdw13H+/VI8NqLkNdoJP9+sv/2gl3WFO5/1YlwmachIJbVFdGZ9wyF7TaXh2
	 3on1alEdkoacM0+71S2YI/EDQ9c2COmv8hs0XsC8kp1MhNPlhfEqUjhELm+3uInj0NcSF
	 +gGtAKT1N7NhW+z0mTtozG2k6UGOUocrR04s9+pNHo7xuX8h84MiYoV7935ZyR/LfnFEF
	 /mI/cyiuUYRdbvnER6PE8kyfW93ICNOeKtGEpdk1HXWYDZEmibrw6O7KI2KL1zQW2DgrO
	 EgV1JkZFFYUK13Skh2u7SvsjbHzDhDH9hub2SlmlddiX4SBjciOAxt6K0qbFf/ljhVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
	b=xs2X8gECPxNrzJtToE60TIigEMMI40+8BOit3WNDcG6b+NtkHEBn2ODl2vXREE/PkHjS
	 SotTgeZJFXo7z+CfrOeR5nr5g8olrnzjVOAGwq8WLVl393aS/72O7RxTqdfgvJLlZNHEo
	 bd8Udnz9H978MsgzS99r2Ka66ADOuKsKQKIYMDKqdsSX9zbLqvbgoOjZZloTCPiMbp3b/
	 O/qAE9cNrRfxWoe0Z4w00Q1jfc7Lel7qHEXoGP2VCPyeu20wDnsqSzwORJBnG0HtVRZTN
	 Iz37hb4YIv4yX9mVIv/V/jvAM+ScAPSb8a1gtOLBiKbtjR52cGA5Ms9HCd2rXgulxmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGfMTwNZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCE7606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBCE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGfMTwNZ
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921e822b7f1so14540156d6.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:01:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404501; cv=none;
        d=google.com; s=arc-20260327;
        b=jnDXSH9LIiHTmKLbI8h2ko3o8PA8uZ2cUitUGfSEzStaNjP3QZF8Wpcu0hrtR+VwMx
         d0ThLQEE8k75GbpTuZjVME+xvpytU3kVZMwdsZ3bqahAqnutrNoPWl06RH4VBLwGq8/5
         xHMCq2AYlMB1nzZxVcIGbNtd9NjeJB6+5gUKgHdL+rxHYqgPEv6oj1EYCWch63N6s+MY
         vONJpPZIJf17nfBRHIUpxeEcFrBafiTfvg+xcDZeMkhnlUxBmuTKYh748PVdls23eCX4
         pWALZPNEkruzzXnmF5raoGlGSPxMcNQjvvp2lHHnDTQLIKri/FE0N/5zUr9fufTZ3k6h
         AVLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        fh=ewVnLt2oUmyVmZ9DN+ZqYEmvYQl4JLzdyLvoXuX3seo=;
        b=iZPR+AeF0rh8ao4jMVZIt4WVUF0wi7QZm9Ra3KKR6T4AcWENLgTchkPJkXaZWtTSqj
         EtdpOfK5EH7ZYhArQkrz5DWC6Ctfyn7eeBawTy5kLwd8ohniHQ2JHTHNxisrLYbIDmg4
         BZbYTgREGQYDWZhlItNlRDFJgkxlHXXrBN6hF3BGrSgnpX9xXlBBYf6oI+sj6WtAzxe8
         kHzS3JC35dCSUCqftpO3aDrS7tjIAxd0s8ieUUhsKqHpY12TgPgWxaCoqSLhcYtU4YnJ
         cNnYYpEq5S5kCD0WDHIDKdo6zOxKi5ZkDlb130nvmSF+b8ojDVUhFnM5PDr+8gJmhAZX
         j5NA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404501; x=1798009301; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        b=pGfMTwNZB7NtLEWCbIdxmy7sKYY2hzGDGdNCqGz2/KrE+NS1DPZhScAsJ7kooyL1ku
         x60sfTeAimOwddk2HR0JtmHdO0fRWm4JhiTqJQxp/ovLG3U3AUj6HFUgVJS1JgnQ/5us
         Lc999npcqU+CBY3IIViq+QzGl43Ggc6K9KKKMjNTGTw7vxbuHmhk+2ARhe31s5tqtMu2
         uThAXTQlt1wwovtswCdo1gSyOf7xZWqQajo79vgeYZUkTjbx8TLvC6+J7xltH8EVC14W
         1impeVZpeVNAC/2hEGJ/PR7LoBoTFKRvWbxwXq1xdzqrU+39cV3c6OraRVJxV5f9OU8C
         5Jng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404501; x=1798009301;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LNmMm+YBiSDTpUhTWD6lvcDk6wUuaWxRDqK9ffz2nLw=;
        b=wQHA/ZeRVp2e7Ql75nx5PTQROSp0IeCOOEQg369rLfuJK2IwQ02MxqgwXYKpxFdaR0
         ALy6PbJDqMEWi8oIPxSwXuVw1QJtcx53Q43+MslO9HipcVm479w5LPDyZHrTmpvPzUfj
         W9Fu6PCW8kBxVqv0H6F2aYN7eVxMZObvXfqzorbTVn0RmNTyymp2k5Z3DALya9HTqtDU
         5E0Om+jJJpqUjp4mN8QZDMUyDSEjvIr++6asMQjL0Lx91NVxA/yXBBkQVhnlfTMD2n/m
         hwpbx4kzwpYt+6ExXfRJGb2P0VIU0G0XwYeyt+CnfI9156utJ0cvmr3d1Evp+zX7/YyJ
         sDVg==
X-Forwarded-Encrypted: i=1; AL+hErGqIu4lGrSx4bRoMn6Ba4kjyMEjF/5pSudvRM7mHLLi79c3ZZLvwzrhY3QFRwtiKyQyKJMb0QJabXC8@vger.kernel.org
X-Gm-Message-State: AB4q+uEA8w1DTvjSCl7E9PyXOuGz/+OsrBQqqKWjxMMtdvOmp1Wrje15
	bY98W+nM+NRyDKbv8ca7G8he2uXjoXWzLoTe9S6KkTIIVLj4gXH0MJ/ZxgU4Ykz7+b9g2Ff+JLq
	pwgNMJXYYaAb2/Sp2J7L5waPoWdwc2DQ=
X-Gm-Gg: AZFdTZenyNMXAbAFz5nhApJQ+D5eI+QE5xbp8HbuflHzULBnIcprF/J0NK3u0+p9f04
	Iwry3/vVaZmQemjh/prcutr1IE2lQvc42/mhYs720GHiq76lPcJm7Uy4+bEA/6lwXgSbgsBHgk6
	QP300sBTqyGYe1AuTmcjHmtaqzg6/B+LoqrsAjiBKPhreXUCvZK3iXS/PatSfCG06mGS54qnm89
	xft1zEP0mPBYVma9u6Prw8f+s4W/BIm/70oEFmQIM0gJ+HTHo0gd/T+PbEIgSCfRRrz9IC2eQzZ
	Bt6cklbuDVrDi5xbsCz79+shURPAzxTMCIFMri95+agMTrWhPx+XFhlq5CoDDvzPw/yxeAqbKqO
	OfOU8SOCwCuS0LxOSjJt+htJKeMN0JpNzXR/TSMGRyWCBPWkGw8SBw59JY2RGTS7x9IYiBkqp2z
	zkLdDMqys+m3N8
X-Received: by 2002:a05:6214:45a1:b0:924:2aaa:8014 with SMTP id
 6a1803df08f44-924355fe8d6mr34102156d6.7.1797404500619; Tue, 15 Dec 2026
 23:01:40 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124224318.227478-1-ansuelsmth@gmail.com>
In-Reply-To: <20261124224318.227478-1-ansuelsmth@gmail.com>
From: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>
Date: Wed, 16 Dec 2026 08:01:27 +0100
X-Gm-Features: Aa3M54rlhh3OMmSb4HnklsCMgpy92wuleiBhvpHKyYGDo2wpUVoW6pFZw48dAIs
Message-ID: <CA+_ehUxWMHav_dNwpfnQe=t_cZYJjFMygXdaGQgiKQHVw-qN9Q@mail.gmail.com>
Subject: Re: [PATCH v6 0/2] phy: airoha: add support for AN7583 PCIe PHY driver
To: Christian Marangi <ansuelsmth@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Il giorno mar 24 nov 2026 alle ore 23:43 Christian Marangi
<ansuelsmth@gmail.com> ha scritto:
>
> This small series introduce support for Airoha AN7583 Gen3 PCIe PHY.
>
> It's not possible to reuse the EN7581 code as the register changed between
> the 2 SoC and also the setup method changed (different calibration logic)
>
> Putting the PHY in a dedicated directory is also needed for other series
> current pending that will add USB PHY support.
>
> Also a dedicated schema is added as the register names is entirely
> different compared to EN7581.
>
> Changes v6:
> - Rebase on top of phy/next
> - Address suggestion by sashiko bot
>
> Changes v5:
> - Rebase on top of phy/next
> - Add Review tag
>
> Changes v4:
> - Add REGMAP_MMIO to kconfig
> - Better handle exit
> - Add additional info on QPHY usage
>
> Changes v3:
> - Improve example for Documentation patch
> - Deinit G3 PHY on QPHY error
>
> Changes v2:
> - Drop move patch (handled in different series)
> - Rework to regmap implementation
> - Rename files to more specific name
> - Add .exit logic
> - Drop QPHY in favor of external PHY handling
> - Update schema with new requirement and improve example
>   Link: https://lore.kernel.org/all/20260827122127.18874-1-ansuelsmth@gmail.com/
>
> Christian Marangi (2):
>   dt-bindings: phy: airoha: Document support for AN7583 Gen3 PCIe PHY
>   phy: airoha: add support for AN7583 Gen3 PCIe PHY driver
>
>  .../phy/airoha,an7583-pcie-gen3-phy.yaml      |  65 ++
>  MAINTAINERS                                   |   8 +
>  drivers/phy/airoha/Kconfig                    |  11 +
>  drivers/phy/airoha/Makefile                   |   1 +
>  drivers/phy/airoha/phy-an7583-pcie-regs.h     | 377 ++++++++
>  drivers/phy/airoha/phy-an7583-pcie.c          | 831 ++++++++++++++++++
>  6 files changed, 1293 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/airoha,an7583-pcie-gen3-phy.yaml
>  create mode 100644 drivers/phy/airoha/phy-an7583-pcie-regs.h
>  create mode 100644 drivers/phy/airoha/phy-an7583-pcie.c
>
> --
> 2.55.0
>

Hi Vinod,

any news for this? It does have review tag and no complain form the bot...
I also checked and there isn't anything to rebase for phy/next.
