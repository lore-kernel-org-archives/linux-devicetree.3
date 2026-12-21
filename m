Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828922;
	b=2rrto/rDyo4DsEEX62XYNHyWeijvjzZh94GmHlHKu+LtZuLqHOXamriTHwFQ+lsB251x
	 mw2YSEj5F05ljxL7UOpaVEgwogIn8vlo8hMLQKJhu5jcKoCl8/KATbyZ2GyW8NowQamw2
	 jK8RL/J4YxOq8nNlexVx5pw7xxSn4ZsUU9fQz3FRdZ8FtKVF+cWf67aUqoTHEoQmb1CVP
	 TXDP3BUnX0hTQuwvpuKg0ewYlEho//OGNqSmN+KtMbehGlEmn1lqKs/TCafVQUc3596Je
	 R+mzyNN9REkj79Tlh6JtK3t+3S6ruWfFg0t36c2ttaSavMAOzy3z98yHTcReBafFIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
	b=4H9RDaYNq8mSYc0HkdEWn0kv9/9zaJ9ey56+6/xpwLZvNgSx0o0A/Sdi0/RKJPleG3rM
	 mXeyx72glz2sOVkEwhJO/DHZ/3DVH3hCXGU/43i+o7xNqpx3+FZ47ood8dlZ0C5s91LN5
	 4lWcBMR6EvH+zZPhaPQVo96dsf9JPsuTTFFR4pGdgVNRvIZKxc+Uo/E1ub4hNq4Zj+2td
	 QzTQgXYlCAFR2xgsExMm49lFKjD85zaSmvQhxoPz2wInIhLOwRu17ibhPPlJ5Bd3xPB1S
	 pJLWVDXspEXcYJ5xbn/w2uoBFjODYZKPY7ZdqgoUUecoe0O3GKdnAUIssoKX1VmtNAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="vZXJ/e0Q";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF75606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF75606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vZXJ/e0Q
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so873188eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 20:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828921; x=1798433721; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=vZXJ/e0QvmmeGsNmzwoXueM6kKdtisSRXDRHTAW4vBvG4UUODR/g/xL2p7Oskt5M0M
         lAVKEg2qjo3SmLcRjbVibINmRrhTrveUafwY/ieCy3auUik34ZbVf6ASWdOpINyrQVJA
         q/z0GSbttQ/Y1cs9YfCcZJBo4rcPBkimw27eq9M/zbITc9jE2lNHVvDnw3ie6q4B4Hyg
         YiwZI9fGdVOTldcqZobP+bvhKe1zD0GrSVqlqmaRAvzk47lxBLXEVwrgHU36CpBCx/qm
         Kj0lecMlYntJwFboEDCQpq5uYFq6qIDOI36JaimvG0GpDxBpsTE8z3eDVtSETXzNZU2g
         mnXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828921; x=1798433721;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pn6BmAjVFuqvMVf1mgnwpIGI7+9G/8y2UXglHurBUho=;
        b=DS9Zl2JZVVFszKGT/CfOpkYbFT/NJ3Qyd4wvCljOjBkJ7qXFqWjI6OQP/KDMcTZC7u
         3bcviXQabpcA3JPTNIe0oBrBdK/jduSzz/u/7vE9OmStnoCvKlLXxX1tKAl5FY11HNtb
         KBVNtepCSvbdxEFGfoNao3bGEWGydIFaYouPXaxOwL32cgqJrmrETCzAqCq38jDZkmnP
         6Mih2iNnt7V3NtjWPFTjIE4xzBdt5lIcU7yFDsNKMZP1dlbyOgMMU99GaOnexEy5YvKS
         d3XLJk0WCVAUh8C1RN6+MTo4AiGoX/zOlPnf6kNxE/kyoWpj5pcIK6GKdGgqGp26/7hQ
         FAzQ==
X-Forwarded-Encrypted: i=1; AL+hErEYI62QoLEOAUFo+3aUR+SgxoiJsq44V53mbuiQ0Gmo8Hk8+HHTEanDxC1idezcQyx+E3XY3KH0qR/5@vger.kernel.org
X-Gm-Message-State: AB4q+uECZ1PYr7VU/Ni1Zg7A8psxr9OBmGVz0eYMD1mtrScZLMQPXlM2
	JVpkQRCsUdzcU257+N00BRCq5vyQ+e6ayGRfeSX9ZePhCwXG6Y99fapvm7WETUwAoYY=
X-Gm-Gg: AZFdTZdcRTwICKng55esiJo1XpWXPZYTxrJS6zjxHhcKa1KJ/sWRwIDNpO8TO9MbUY9
	ctHXkGdaz4jD+ZuBWsvjECjxiPuL80P7u2mOKsSwdXLtyD2C3M5U2gnMEWRV1/NFDMSFHHJWH9P
	iE2I7OrzUmKBFv/AEieStMCK409RmrX4uomT/6tgpRNTcGZ0XGg8/KiI0Uudj+SKmHMaG4uKjx6
	6V+srdATS6isL28Up8hTuaBJAYr7D8T1bQ6Qd+U+J3KOwmCqUoPKqs0Gt0Ybxj3uL/DPsSO9FI5
	fWdW6iqSto/rLO8NkpS0qbW8XKuO6JZ0UXTuv6ZOovZYSzxJ9QHSnAyhshQf/jMxVGNIMkrJrpG
	Nx702t3KPnEaYAOPYvuqVLOLHkNV7Gafsz6o0+4B/AqjOA9Qe/fWn4/vcDHMmWTWGtz58pWluU9
	3bRgNJBqNhSaDTauxxT8ih78a+jDyrHFlTPqvh641oKXT9/tRD0WQkK2KAbf2A7uE836ZleYqAQ
	n7Z8FF3cZ4jVlNwIlwPbPd9feDTBRjmKz2sHNnsBNDxevUK/l8g4/UvvlYK01x+Ky//UEdMQ21M
	5epSzjJRogkR3H3jUHEIALwQDeLUJFJOvQkMXuFFSgK3ClS5N7w=
X-Received: by 2002:a05:7301:2f86:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38a99f970e0mr7521437eec.3.1797828920747;
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm20107016eec.23.2026.12.20.20.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:55:20 -0800 (PST)
Date: Mon, 21 Dec 2026 10:25:17 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Venkat Yadlapati <venkat.yadlapati@yahoo.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	linux-mediatek@lists.infradead.org,
	Hector Yuan <hector.yuan@mediatek.com>, linux-pm@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v2] dt-bindings: cpufreq: mediatek-hw: Add MT6983
Message-ID: <ayixNQ-I4h046gQ9@vireshk-B250M-D3H>
References: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>
 <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>

On 18-12-26, 09:43, Krzysztof Kozlowski wrote:
> 
> On Sun, 13 Dec 2026 22:20:37 +0530, Venkat Yadlapati wrote:
> > The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> > Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> > own register range in the CPUFREQ hardware.
> > 
> > Add a compatible for it, with the generic one as fallback, and allow it
> > three register ranges. The other SoCs keep at most two.
> > 
> > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > ---
> > I used an LLM-based coding assistant to help write and split this
> > patch. I reviewed every change and tested it on the OnePlus Pad.
> > ---
> > Changes in v2:
> > - Add a mediatek,mt6983-cpufreq-hw compatible with the generic fallback,
> >   and allow the third performance domain for it only, instead of for all
> >   SoCs (Sashiko, Zhongqiu).
> > - Link to v1: https://patch.msgid.link/20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com
> > ---
> >  .../bindings/cpufreq/cpufreq-mediatek-hw.yaml      | 23 ++++++++++++++++++++--
> >  1 file changed, 21 insertions(+), 2 deletions(-)
> > [...]
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Applied. Thanks.
 

-- 
viresh
