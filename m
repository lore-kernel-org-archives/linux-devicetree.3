Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204301;
	b=CeLH27H2nAkrIhD56yv5DDenLiqdrrp4/53SU5Bd2fDYeXPkuhgRVq/3K4X1UT64ihYH
	 0XlnSX++Y3Ni0eXbryzgGi0+DWV+3+q3PIkqeAjz+dJOD5SmJK3u9JmOxQgd6bzXuD5h9
	 3dNjX46dXTTulLYANAFhzxGJ1VJr/2qr7s2fb+QVn75TDcHetDTy+/v8kW/aXAdzsRxw6
	 /BTAgd9cMAFSfojYMQfIxsOVLYo37ry6BA/NcWV0Hlic89B9g+iKZw5FEfQTusrqprsYA
	 I/LimXZtIcOgKW91QjhfNopq2+QfW9bhAba7Hed0bnM7vl7yZMCIozliWoG7/O91erA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204301;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CFRx1l3vnsWzwjr8UbIW6qip8VMjinqMNK2I5WR6Bg8=;
	b=HB3+RRtxYJVViJqp/1rQTxIsgdFU+9mMjnoGBsafI/HoIihzRV9E9iyIYaTgU9o1oVDN
	 BuYXtEWhYYB5zanYEgetjLeHgJnlvPdjz+HH1a/c/LiCEWefG/0qvw4q/qQhDeLi7nZ5B
	 sVelBY969nba+6aeAnvQfLbTPkRcj8aW7bIEEsUDDWp55FpvQ0461lbE9Opc83uP9oBhZ
	 7xW/1P4vLMOmBB2c149QeZg5ieiTUWMHD3Lu2na8GNqo3AAKRjgjqZo+A2J97CMuBbXwD
	 yVVbivNaEl/4DG3wwqZuS8NNa+j0esQMv7MjCDn2+ki+quGhwfwBZY3MxNCf8s+pIWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=XKYziyv4;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797F7606A333
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 797F7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=XKYziyv4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=CFRx
	1l3vnsWzwjr8UbIW6qip8VMjinqMNK2I5WR6Bg8=; b=XKYziyv4F4U6sjpYWVtr
	K/M0Bo8/H4XrmOAsAPH8wkVmRm0t1d2a1c8V6MxtRKtpAMNzbkzzcIvZYxCKT69W
	9csgPoLzdxzk5zLJr371RBSBfqHkVUt8G1gYOCH4x/xTSpQWuLa5ip0a1r16ctdd
	4JskcOKBengT/arKuUHmCm9ZoAZ/sOvhQR8WtTN2/UZjzWfLq3pWQ8112RbLYyI+
	vaYGXZE4mF/+HDzyhbCEsaNM7VVU39U66wjLZkfR9Vwzd5lfflJCGQC/5lA1TtQa
	MKRtxE9qpW9l6Ic3UbrfQO0KCk8BKFnfTMPd4TZLuJKEp/OA9BTjvrgdkGvCLSVW
	WQ==
Received: (qmail 684575 invoked from network); 2 Dec 2026 10:38:17 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 10:38:17 +0100
X-UD-Smtp-Session: l3s3148p1@fDoWZ6NhwOgujnvT
Date: Wed, 2 Dec 2026 10:38:17 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH v7 04/14] clk: renesas: r8a78000: Add clk_hw to clk_map
Message-ID: <aw_nCRWgQnS4_RDX@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <2662280c1da8bef86018c4ea2663ddf5b14f1639.1796043912.git.geert+renesas@glider.be>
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
In-Reply-To: <2662280c1da8bef86018c4ea2663ddf5b14f1639.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:35PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Prepare for mapping to other than fixed-rate clocks by adding an array
> of clk_hw pointers, indexed by the clock map entry index, and populating
> it up-front.
> 
> Move r8a78000_cpg_priv.fixed_hws into get_hws(), as it is no longer
> needed afterwards, and drop NUM_FIXED_CLKS.

This one I didn't really get, but I trust you and Marek. Just some
namespace issues I discovered now...

> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

This one still stands. It works fine for me.

> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

> -static const unsigned long fixed_clk_rates[NUM_FIXED_CLKS] = {
> +static const unsigned long fixed_clk_rates[] = {

r8a78000_fixed_clk_rates?

> +static int clk_id_map_find(const struct clk_id_map *map, u32 dt_id)

r8a78000_clk_id_map_find?

> +static struct clk_hw **register_fixed_clks(struct device *dev)

r8a78000_ prefix?

> +static struct clk_hw **get_hws(struct r8a78000_cpg_priv *priv)

r8a78000_ prefix?

