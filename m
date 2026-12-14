Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248902;
	b=Zdkf+OVbBFSImstNfN28UA9O3GoNh7BV0pTmFh/KNiNS4Dz7E3d83v4S6qLe5UYXJOFL
	 iftEv0mTr2ehr3nIuHkrI36OleDMG49ZotPz8HpdiLnWJ2zmmpKbP8kACKnZ4u32srtYR
	 q7Q0ZSSYjWUQmHsJfd+k649QHWlvj1lFURcGffXaT+O9qb45/pn8d1btSIPK05aFQR6uu
	 NexU7UW9Dhk9qTKXz7tC5UR6+MUS3lsFrvqhfKh/usI/bTX88cOaSIX3cO0GebIm9Gtms
	 pdfway9MqGjRx7LB8noVXjnkG8Qz8mplLJzpvDuJK2/VYshOHdAaiGxRRs/ApQBTAjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248902;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=v1v13IMuvVabMRfqQiK3JOzj2T8fJyv58erkfeYNIs8=;
	b=fpV+y6qS65+3NYJw6J8lzO57QO9FpMWWeDMWNVdq4CBgHxYWmBjfAoR/BtdrKRYtj1AM
	 cR8ucfUt9/2AtPDV8g7YouMZRldnUsc57MSQvl8/shIiqLzYq1F61ygWxbAuUb7D3CzBw
	 yVsbEu1pbjQFFbT7RwLTideMaSO+/hoRest3h5U584U1t550QlLQUjrL+3JU3GwFTDXDu
	 XrqJ9+Y0e0GIBVigkDbUSTIt0LsKVANlVfe3X3hWe2QErafUz1htaq/TqACChNKLdEd5B
	 q1zI6JSkkkrxtZ8K0AiAaJY99gKpjpxQ+jnBII+tur6a2o6uYy3mqZAF9RyY46+X/ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=rvLoR6tw;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003F1606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=rvLoR6tw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797248899; x=1797508099;
	bh=v1v13IMuvVabMRfqQiK3JOzj2T8fJyv58erkfeYNIs8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rvLoR6tw+gRYCZM7qFAAKzNoyKk57iWcA9Mn3aZPmd/ipYmwwOJ3eUt8XCtpUcOUu
	 tfWK5H8RvdAZ24E8XgA6NFK/DYCKxyQq0bSoLNAwvdTmHp3iF1LxES2S9ahJ5/Xknn
	 OR5VLnovQuhjkS300WQ2gcqmee4VOxdX3YG6ZUVIMSt4tFQx+M/DckoCqeQiUvcarB
	 u4CMnDraoQWMFLHrSIPnXqJVtO53YSuRs599v/9SdsU7EtWCEzFq238FLlcHD2EJbj
	 mrqGso/ZIr7Y9bZaFVyfu+BNMSfK7ATdtEBL7P58eileczNRqWmUSIIYp+RAPiPfRS
	 lVPvpiMtrNQ7Q==
Date: Mon, 14 Dec 2026 11:48:14 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Lala Lin <lala.lin@mediatek.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: nvmem: mediatek,efuse: Add MT6983
Message-ID: <j6VuA9Htk1IZ5_OsG1Iuy0K0rIW8L98paHtU1IWs3Ph5sLIHkAxeqR9oo0gzNwJ6H5QiG6tsZ_Ofj3_KodMd9t0NLh6w3tOqW39pLnzQ7QA=@protonmail.com>
In-Reply-To: <20261213-aries-efuse-v1-1-7e602b459359@yahoo.com>
References: <20261213-aries-efuse-v1-1-7e602b459359@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a0fd6d4c72b694a68aab29737faa06a8c92be616
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

On Sunday, December 13th, 2026 at 10:33 AM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The MT6983 (Dimensity 9000) eFuse is compatible with the generic
> MediaTek one.

Correct me if I'm wrong, but I'm pretty sure mt6983 has speedbins for
both CPU and GPU. In this case, fallback compatible should be mt8186.

Best regards,
Roman
